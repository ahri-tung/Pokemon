//
//  PokemonDetailViewModel.swift
//  AhriPokemon
//
//  Created by Ahri on 2025/11/16.
//

import Foundation
import SwiftUI
import Combine

// MARK: - Pokemon Detail ViewModel
@MainActor
class PokemonDetailViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published var weight: String = "0.0"
    @Published var height: String = "0.0"
    @Published var hp: Int = 0
    @Published var atk: Int = 0
    @Published var def: Int = 0
    @Published var spd: Int = 0
    @Published var isFavorite: Bool = false
    @Published var isLoading: Bool = true
    @Published var errorMessage: String?
    
    // MARK: - Constants
    let maxStat = 255
    
    // MARK: - Private Properties
    private let pokemonService = PokemonService()
    private let pokemonId: Int
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Initializer
    init(pokemonId: Int) {
        self.pokemonId = pokemonId
        self.isFavorite = FavoriteManager.shared.isFavorited(id: pokemonId)
        setupFavoriteObserver()
    }
    
    // MARK: - Setup Observer
    private func setupFavoriteObserver() {
        // 監聽 FavoriteManager 的收藏狀態變化
        FavoriteManager.shared.$favoriteIds
            .map { [weak self] favoriteIds in
                guard let self = self else { return false }
                return favoriteIds.contains(self.pokemonId)
            }
            .assign(to: &$isFavorite)
    }
    
    // MARK: - Public Methods
    
    /**
     載入寶可夢詳細資料
     */
    func loadPokemonDetail() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let detail = try await pokemonService.fetchPokemonDetail(id: pokemonId)
            
            // 更新資料
            self.weight = formatWeight(detail.weight)
            self.height = formatHeight(detail.height)
            parseStats(detail.stats)
            
            isLoading = false
        } catch {
            errorMessage = "載入寶可夢詳細資料失敗: \(error.localizedDescription)"
            isLoading = false
            print("載入寶可夢詳細資料失敗: \(error)")
        }
    }
    
    /**
     切換收藏狀態
     */
    func toggleFavorite() {
        isFavorite = FavoriteManager.shared.toggleFavorite(id: pokemonId)
    }
    
    /**
     計算漸層顏色
     - Parameter types: 寶可夢類型陣列
     - Returns: 漸層顏色陣列
     */
    func gradientColors(for types: [String]) -> [Color] {
        if types.count >= 2 {
            return [
                Color(AppColor.colorForType(types[0])),
                Color(AppColor.colorForType(types[1]))
            ]
        } else if types.count == 1 {
            return [
                Color(AppColor.colorForType(types[0])),
                Color(AppColor.colorForType(types[0])).opacity(0.7)
            ]
        } else {
            return [Color.gray, Color.gray.opacity(0.7)]
        }
    }
    
    // MARK: - Private Methods
    
    /**
     格式化體重（百克轉公斤）
     - Parameter weight: API 回傳的體重值（單位：百克）
     - Returns: 格式化後的體重字串
     */
    private func formatWeight(_ weight: Int) -> String {
        return String(format: "%.1f", Double(weight) / 10.0)
    }
    
    /**
     格式化身高（分米轉公尺）
     - Parameter height: API 回傳的身高值（單位：分米）
     - Returns: 格式化後的身高字串
     */
    private func formatHeight(_ height: Int) -> String {
        return String(format: "%.1f", Double(height) / 10.0)
    }
    
    /**
     解析能力值
     - Parameter stats: API 回傳的能力值陣列
     */
    private func parseStats(_ stats: [StatElement]) {
        for stat in stats {
            switch stat.stat.name {
            case "hp":
                self.hp = stat.baseStat
            case "attack":
                self.atk = stat.baseStat
            case "defense":
                self.def = stat.baseStat
            case "speed":
                self.spd = stat.baseStat
            default:
                break
            }
        }
    }
}

