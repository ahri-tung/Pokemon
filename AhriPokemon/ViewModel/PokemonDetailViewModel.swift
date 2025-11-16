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
/// 負責管理 Pokemon 詳細頁面的 UI 邏輯
/// 注意：Pokemon 的基本資料（體重、身高、能力值等）已在 PokemonDisplayData 中，
/// 此 ViewModel 僅負責 UI 相關邏輯（收藏、顏色計算等）
@MainActor
class PokemonDetailViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published var isFavorite: Bool = false
    
    // MARK: - Constants
    let maxStat = 255
    
    // MARK: - Private Properties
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
}

