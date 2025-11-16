//
//  FavoriteManager.swift
//  AhriPokemon
//
//  Created by Ahri on 2025/11/14.
//

import Foundation
import Combine

// MARK: - Favorite Manager (單例模式)
class FavoriteManager: ObservableObject {
    
    // MARK: - Singleton
    static let shared = FavoriteManager()
    
    // MARK: - Published Properties
    /// 收藏狀態變更通知（用於跨頁面同步）
    @Published private(set) var favoriteIds: Set<Int> = []
    
    // MARK: - Constants
    private let favoritesKey = "FavoritePokemon"
    
    // MARK: - Notification Names
    static let favoriteDidChangeNotification = Notification.Name("FavoriteDidChange")
    
    private init() {
        // 初始化時載入已收藏的 Pokemon
        self.favoriteIds = Set(getFavorites())
    }
    
    // MARK: - Public Methods
    
    /**
     檢查 Pokemon 是否已收藏
     - Parameter id: Pokemon ID
     - Returns: 是否已收藏
     */
    func isFavorited(id: Int) -> Bool {
        return favoriteIds.contains(id)
    }
    
    /**
     添加 Pokemon 到收藏
     - Parameter id: Pokemon ID
     */
    func addFavorite(id: Int) {
        if !favoriteIds.contains(id) {
            favoriteIds.insert(id)
            saveFavorites()
            notifyFavoriteChanged(id: id, isFavorited: true)
        }
    }
    
    /**
     從收藏中移除 Pokemon
     - Parameter id: Pokemon ID
     */
    func removeFavorite(id: Int) {
        if favoriteIds.contains(id) {
            favoriteIds.remove(id)
            saveFavorites()
            notifyFavoriteChanged(id: id, isFavorited: false)
        }
    }
    
    /**
     切換收藏狀態
     - Parameter id: Pokemon ID
     - Returns: 切換後的狀態（true = 已收藏，false = 未收藏）
     */
    @discardableResult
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
        return favoriteIds.count
    }
    
    // MARK: - Private Methods
    
    /**
     儲存收藏列表到 UserDefaults
     */
    private func saveFavorites() {
        let favoritesArray = Array(favoriteIds).sorted()
        UserDefaults.standard.set(favoritesArray, forKey: favoritesKey)
    }
    
    /**
     發送收藏狀態變更通知
     - Parameters:
       - id: Pokemon ID
       - isFavorited: 是否已收藏
     */
    private func notifyFavoriteChanged(id: Int, isFavorited: Bool) {
        NotificationCenter.default.post(
            name: FavoriteManager.favoriteDidChangeNotification,
            object: nil,
            userInfo: ["pokemonId": id, "isFavorited": isFavorited]
        )
    }
}

