//
//  FavoriteManager.swift
//  AhriPokemon
//
//  Created by Ahri on 2025/11/14.
//

import Foundation

// MARK: - Favorite Manager (單例模式)
class FavoriteManager {
    
    // MARK: - Singleton
    static let shared = FavoriteManager()
    
    private init() {}
    
    // MARK: - Constants
    private let favoritesKey = "FavoritePokemon"
    
    // MARK: - Public Methods
    
    /**
     檢查 Pokemon 是否已收藏
     - Parameter id: Pokemon ID
     - Returns: 是否已收藏
     */
    func isFavorited(id: Int) -> Bool {
        let favorites = getFavorites()
        return favorites.contains(id)
    }
    
    /**
     添加 Pokemon 到收藏
     - Parameter id: Pokemon ID
     */
    func addFavorite(id: Int) {
        var favorites = getFavorites()
        if !favorites.contains(id) {
            favorites.append(id)
            saveFavorites(favorites)
        }
    }
    
    /**
     從收藏中移除 Pokemon
     - Parameter id: Pokemon ID
     */
    func removeFavorite(id: Int) {
        var favorites = getFavorites()
        if let index = favorites.firstIndex(of: id) {
            favorites.remove(at: index)
            saveFavorites(favorites)
        }
    }
    
    /**
     切換收藏狀態
     - Parameter id: Pokemon ID
     - Returns: 切換後的狀態（true = 已收藏，false = 未收藏）
     */
    func toggleFavorite(id: Int) -> Bool {
        if isFavorited(id: id) {
            removeFavorite(id: id)
            return false
        } else {
            addFavorite(id: id)
            return true
        }
    }
    
    /**
     取得所有收藏的 Pokemon ID
     - Returns: Pokemon ID 陣列
     */
    func getFavorites() -> [Int] {
        return UserDefaults.standard.array(forKey: favoritesKey) as? [Int] ?? []
    }
    
    /**
     取得收藏數量
     - Returns: 收藏的 Pokemon 數量
     */
    func getFavoriteCount() -> Int {
        return getFavorites().count
    }
    
    // MARK: - Private Methods
    
    /**
     儲存收藏列表到 UserDefaults
     */
    private func saveFavorites(_ favorites: [Int]) {
        UserDefaults.standard.set(favorites, forKey: favoritesKey)
    }
}

