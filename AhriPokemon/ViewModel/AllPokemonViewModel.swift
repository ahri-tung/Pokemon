//
//  AllPokemonViewModel.swift
//  AhriPokemon
//
//  Created by Ahri on 2025/11/15.
//

import Foundation
import Combine

// MARK: - AllPokemon ViewModel
/// 負責管理所有 Pokemon 列表的 ViewModel (SwiftUI + MVVM)
@MainActor
class AllPokemonViewModel: ObservableObject {
    
    // MARK: - Properties
    private let pokemonService = PokemonService()
    
    // 資料屬性（使用 @Published 讓 SwiftUI 自動更新）
    @Published var displayedPokemons: [PokemonDisplayData] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    // 分頁屬性
    private let itemsPerPage = 20
    private var currentPage = 0
    @Published private(set) var totalPokemonCount: Int = 0  // 從 API 動態獲取的 Pokemon 總數
    
    // MARK: - 初始化載入
    /**
     首次載入 Pokemon 資料（先取得總數，再載入第一頁）
     */
    func loadInitialPokemons() async {
        guard displayedPokemons.isEmpty else { return }
        
        // 先取得 Pokemon 總數
        do {
            totalPokemonCount = try await pokemonService.fetchPokemonCount()
            print("📊 Pokemon 總數: \(totalPokemonCount)")
        } catch {
            print("⚠️ 無法取得 Pokemon 總數，使用預設值")
            totalPokemonCount = 1302  // 使用預設值作為備用
        }
        
        // 再載入第一頁資料
        await loadMorePokemons()
    }
    
    // MARK: - 分頁載入
    /**
     載入更多 Pokemon（分頁載入）
     */
    func loadMorePokemons() async {
        guard !isLoading else { return }
        
        let offset = currentPage * itemsPerPage
        
        // 檢查是否還有更多資料
        guard offset < totalPokemonCount else {
            print("📭 沒有更多 Pokemon 了")
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        do {
            print("📦 載入第 \(currentPage + 1) 頁 (offset: \(offset), limit: \(itemsPerPage))...")
            
            // 重用 PokemonService.fetchPokemons() 方法
            let pokemonDetails = try await pokemonService.fetchPokemons(limit: itemsPerPage, offset: offset)
            
            // 轉換：PokemonDetail -> PokemonDisplayData
            // 使用 PokemonService 的轉換方法
            let displayData = pokemonService.convertToDisplayData(pokemonDetails)
            
            displayedPokemons.append(contentsOf: displayData)
            currentPage += 1
            
            print("✅ 第 \(currentPage) 頁載入完成，獲取 \(displayData.count) 個 Pokemon")
            print("   目前總計顯示: \(displayedPokemons.count) / \(totalPokemonCount)")
            
        } catch {
            let errorMsg = "載入 Pokemon 資料失敗: \(error.localizedDescription)"
            print("❌ \(errorMsg)")
            errorMessage = errorMsg
        }
        
        isLoading = false
    }
    
    // MARK: - Helper Methods
    
    /**
     檢查是否需要載入更多資料
     */
    func loadMorePokemonsIfNeeded(currentIndex: Int) {
        // 當滾動到倒數第 5 個項目時，開始載入下一頁
        let thresholdIndex = displayedPokemons.count - 5
        
        if currentIndex >= thresholdIndex {
            Task {
                await loadMorePokemons()
            }
        }
    }
    
    /**
     檢查是否還有更多資料
     */
    var hasMorePokemons: Bool {
        return displayedPokemons.count < totalPokemonCount
    }
}
