//
//  HomeViewModel.swift
//  AhriPokemon
//
//  Created by Ahri on 2025/11/14.
//

import Foundation

// MARK: - Home ViewModel
class HomeViewModel {
    
    // MARK: - Properties
    private let pokemonService = PokemonService()
    
    // 資料屬性
    private(set) var featuredPokemons: [PokemonDisplayData] = []
    private(set) var pokemonGroups: [[PokemonDisplayData]] = []
    private(set) var pokemonTypes: [String] = []
    private(set) var regions: [(name: String, locationsCount: Int)] = []
    
    // 狀態屬性
    private(set) var isLoading = false
    private(set) var errorMessage: String?
    
    // MARK: - Callbacks (通知 View 更新)
    var onDataUpdated: (() -> Void)?
    var onTypesUpdated: (() -> Void)?
    var onRegionsUpdated: (() -> Void)?
    var onError: ((String) -> Void)?
    var onLoadingStateChanged: ((Bool) -> Void)?
    
    // MARK: - 取得 Pokemon 類型
    /**
     從 API 獲取所有 Pokemon 類型
     */
    func fetchPokemonTypes() async {
        do {
            // 從 Service 獲取原始資料
            let response = try await pokemonService.fetchTypes()
            
            // 轉換：提取類型名稱並排序
            let types = response.results.map { $0.name }.sorted()
            
            await MainActor.run {
                self.pokemonTypes = types
                print("✅ 成功獲取 \(types.count) 種 Pokemon 類型")
                print("類型列表: \(types.joined(separator: ", "))")
                
                // 通知 View 更新
                self.onTypesUpdated?()
            }
            
        } catch {
            let errorMsg = "獲取 Pokemon 類型失敗: \(error.localizedDescription)"
            
            await MainActor.run {
                print("❌ \(errorMsg)")
                self.onError?(errorMsg)
            }
        }
    }
    
    // MARK: - 取得首頁精選 Pokemon
    /**
     取得首頁精選的 9 個 Pokemon 並分組
     */
    func fetchFeaturedPokemons() async {
        // 更新載入狀態
        await updateLoadingState(true)
        
        do {
            // 1. 從 Service 獲取原始資料
            let pokemonDetails = try await pokemonService.fetchPokemons(limit: 9, offset: 0)
            
            // 2. 轉換：PokemonDetail -> PokemonDisplayData
            let displayData = pokemonDetails.map { detail in
                convertToDisplayData(detail)
            }
            
            // 3. 打印獲取到的資料（Debug 用）
            logFetchedPokemons(displayData)
            
            // 4. 處理資料：分組
            let groups = groupPokemons(displayData, groupSize: 3)
            
            // 5. 更新資料
            await MainActor.run {
                self.featuredPokemons = displayData
                self.pokemonGroups = groups
                self.errorMessage = nil
                
                print("✅ 資料處理完成，共 \(groups.count) 組")
                
                // 通知 View 更新
                self.onDataUpdated?()
            }
            
        } catch {
            // 錯誤處理
            let errorMsg = "獲取 Pokemon 資料失敗: \(error.localizedDescription)"
            
            await MainActor.run {
                self.errorMessage = errorMsg
                print("❌ \(errorMsg)")
                
                // 通知 View 錯誤
                self.onError?(errorMsg)
            }
        }
        
        // 更新載入狀態
        await updateLoadingState(false)
    }
    
    // MARK: - Private Helper Methods
    
    /**
     轉換：PokemonDetail -> PokemonDisplayData
     - Parameter detail: API 原始資料
     - Returns: UI 顯示用的資料
     */
    private func convertToDisplayData(_ detail: PokemonDetail) -> PokemonDisplayData {
        return PokemonDisplayData(
            id: detail.id,
            name: detail.name.uppercased(),
            types: detail.types.map { $0.type.name.capitalized },
            imageURL: detail.sprites.other.officialArtwork.frontDefault
        )
    }
    
    /**
     將 Pokemon 陣列分組
     - Parameter pokemons: Pokemon 陣列
     - Parameter groupSize: 每組的大小
     - Returns: 分組後的二維陣列
     */
    private func groupPokemons(_ pokemons: [PokemonDisplayData], groupSize: Int) -> [[PokemonDisplayData]] {
        return stride(from: 0, to: pokemons.count, by: groupSize).map {
            Array(pokemons[$0..<min($0 + groupSize, pokemons.count)])
        }
    }
    
    /**
     打印獲取到的 Pokemon 資料（Debug 用）
     */
    private func logFetchedPokemons(_ pokemons: [PokemonDisplayData]) {
        print("=== 成功獲取 \(pokemons.count) 個 Pokemon ===")
        for (index, pokemon) in pokemons.enumerated() {
            print("[\(index + 1)] ID: \(pokemon.id), 名字: \(pokemon.name)")
            print("    屬性: \(pokemon.types.joined(separator: ", "))")
            print("    圖片URL: \(pokemon.imageURL)")
            print("---")
        }
    }
    
    /**
     更新載入狀態
     */
    private func updateLoadingState(_ loading: Bool) async {
        await MainActor.run {
            self.isLoading = loading
            self.onLoadingStateChanged?(loading)
        }
    }
    
    // MARK: - 取得 Regions
    /**
     從 API 獲取 Regions 資料（前6個）
     */
    func fetchRegions() async {
        do {
            // 從 Service 獲取 Region 詳細資料
            let regionDetails = try await pokemonService.fetchRegions(limit: 6)
            
            // 轉換：提取地區名稱和 locations 數量
            let regions = regionDetails.map { detail in
                (name: detail.name.capitalized, locationsCount: detail.locations.count)
            }
            
            await MainActor.run {
                self.regions = regions
                print("✅ 成功獲取 \(regions.count) 個 Region")
                for region in regions {
                    print("  - \(region.name): \(region.locationsCount) locations")
                }
                
                // 通知 View 更新
                self.onRegionsUpdated?()
            }
            
        } catch {
            let errorMsg = "獲取 Regions 失敗: \(error.localizedDescription)"
            
            await MainActor.run {
                print("❌ \(errorMsg)")
                self.onError?(errorMsg)
            }
        }
    }
}

