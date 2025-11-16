# 神奇寶貝收藏功能 (Favorite Feature)

## 📋 功能概述

這個收藏功能允許用戶在三個不同的頁面收藏神奇寶貝，並且收藏狀態會即時同步到所有頁面：
- **HomePage** (UIKit)
- **AllPokemon** (SwiftUI)  
- **PokemonDetailView** (SwiftUI)

## 🏗 架構設計 (MVVM)

### 1. Model - FavoriteManager (單例模式)
**位置**: `AhriPokemon/Manager/FavoriteManager.swift`

**功能**:
- 使用 `UserDefaults` 儲存收藏的神奇寶貝 ID
- 使用 `@Published` 屬性發布收藏狀態變化（支援 SwiftUI）
- 使用 `NotificationCenter` 發送收藏狀態變更通知（支援 UIKit）
- 提供 `isFavorited(id:)`, `addFavorite(id:)`, `removeFavorite(id:)`, `toggleFavorite(id:)` 方法

**關鍵實現**:
```swift
class FavoriteManager: ObservableObject {
    static let shared = FavoriteManager()
    
    // SwiftUI 監聽
    @Published private(set) var favoriteIds: Set<Int> = []
    
    // UIKit 監聽
    static let favoriteDidChangeNotification = Notification.Name("FavoriteDidChange")
    
    // UserDefaults 儲存
    private let favoritesKey = "FavoritePokemon"
}
```

### 2. ViewModel

#### PokemonDetailViewModel (SwiftUI)
**位置**: `AhriPokemon/ViewModel/PokemonDetailViewModel.swift`

**功能**:
- 使用 Combine 監聽 `FavoriteManager.favoriteIds` 的變化
- 自動更新 `isFavorite` 狀態
- 提供 `toggleFavorite()` 方法給 View 調用

**關鍵實現**:
```swift
private func setupFavoriteObserver() {
    FavoriteManager.shared.$favoriteIds
        .map { [weak self] favoriteIds in
            guard let self = self else { return false }
            return favoriteIds.contains(self.pokemonId)
        }
        .assign(to: &$isFavorite)
}
```

#### HomeViewModel (UIKit)
**位置**: `AhriPokemon/ViewModel/HomeViewModel.swift`

**功能**:
- 負責載入首頁精選神奇寶貝資料
- 不直接處理收藏功能（由 Cell 處理）

### 3. View

#### HomePage (UIKit)
**位置**: `AhriPokemon/View/HomePage.swift`

- 使用 `PokemonGroupCell` 顯示神奇寶貝
- 每個 Cell 包含 3 個 `PokemonCellView`
- 每個 `PokemonCellView` 都有收藏按鈕

#### PokemonGroupCell & PokemonCellView (UIKit)
**位置**: `AhriPokemon/View/PokemonGroupCell.swift`

**功能**:
- 使用 `NotificationCenter` 監聽收藏狀態變化
- 當收藏狀態改變時，自動更新按鈕狀態 (greyBall ↔ redBall)

**關鍵實現**:
```swift
// 監聽通知
NotificationCenter.default.addObserver(
    self,
    selector: #selector(favoriteDidChange(_:)),
    name: FavoriteManager.favoriteDidChangeNotification,
    object: nil
)

// 處理收藏變化
@objc private func favoriteDidChange(_ notification: Notification) {
    // 更新按鈕狀態
    favoriteButton.isSelected = isFavorited
}
```

#### AllPokemon (SwiftUI)
**位置**: `AhriPokemon/View/AllPokemon.swift`

- 使用 `PokemonCard` 顯示神奇寶貝列表
- 每個 `PokemonCard` 都有收藏按鈕

#### PokemonCard (SwiftUI)
**位置**: `AhriPokemon/View/PokemonCard.swift`

**功能**:
- 使用 `@ObservedObject` 監聽 `FavoriteManager`
- 使用 `.onChange(of:)` 監聽收藏狀態變化
- 自動更新按鈕狀態 (greyBall ↔ redBall)

**關鍵實現**:
```swift
@ObservedObject private var favoriteManager = FavoriteManager.shared

.onChange(of: favoriteManager.favoriteIds) { _ in
    isFavorite = favoriteManager.isFavorited(id: pokemonId)
}
```

#### PokemonDetailView (SwiftUI)
**位置**: `AhriPokemon/View/PokemonDetailView.swift`

**功能**:
- 使用 `PokemonDetailViewModel` 管理收藏狀態
- 顯示收藏按鈕並允許用戶切換收藏狀態

## 🔄 資料流程

### 1. 用戶點擊收藏按鈕
```
用戶點擊 greyBall/redBall
    ↓
FavoriteManager.toggleFavorite(id:)
    ↓
更新 favoriteIds (Set<Int>)
    ↓
儲存到 UserDefaults
    ↓
發送通知 (NotificationCenter) 和更新 @Published 屬性
```

### 2. 跨頁面同步 (SwiftUI)
```
FavoriteManager.favoriteIds 改變
    ↓
@ObservedObject 或 Combine 監聽到變化
    ↓
自動更新 View 的 isFavorite 狀態
    ↓
按鈕圖片自動切換 (greyBall ↔ redBall)
```

### 3. 跨頁面同步 (UIKit)
```
FavoriteManager 發送通知
    ↓
NotificationCenter 接收通知
    ↓
PokemonCellView.favoriteDidChange(_:)
    ↓
更新按鈕的 isSelected 狀態
    ↓
按鈕圖片自動切換 (greyBall ↔ redBall)
```

## 💾 資料儲存

### UserDefaults
- **Key**: `"FavoritePokemon"`
- **Value**: `[Int]` (神奇寶貝 ID 陣列)
- **範例**: `[1, 4, 7, 25]` (收藏了 Bulbasaur, Charmander, Squirtle, Pikachu)

### 生命週期
1. **App 啟動**: `FavoriteManager` 初始化時從 UserDefaults 讀取收藏列表
2. **收藏/取消收藏**: 立即儲存到 UserDefaults
3. **App 關閉**: 資料已儲存，下次啟動時自動恢復

## ✨ 特點

### 1. 即時同步
- 在任何頁面改變收藏狀態，所有頁面立即更新
- 支援 UIKit 和 SwiftUI 混合架構

### 2. 離線儲存
- 使用 UserDefaults 本地儲存
- 不需要網路連線
- App 重啟後資料保留

### 3. MVVM 架構
- **Model**: FavoriteManager
- **View**: HomePage, AllPokemon, PokemonDetailView, PokemonCard, PokemonGroupCell
- **ViewModel**: HomeViewModel, PokemonDetailViewModel

### 4. 效能優化
- 使用 `Set<Int>` 而非 `[Int]` 加快查詢速度 O(1)
- 只在狀態改變時才儲存到 UserDefaults
- 使用 `weak self` 避免記憶體洩漏

## 🧪 測試場景

### 測試 1: HomePage 收藏 → AllPokemon 同步
1. 在 HomePage 點擊某隻神奇寶貝的 greyBall (變成 redBall)
2. 導航到 AllPokemon 頁面
3. 驗證：該神奇寶貝的球應該是 redBall

### 測試 2: PokemonDetailView 收藏 → HomePage 同步
1. 從 HomePage 進入某隻神奇寶貝的詳細頁面
2. 點擊收藏按鈕 (greyBall → redBall)
3. 返回 HomePage
4. 驗證：該神奇寶貝的球應該是 redBall

### 測試 3: App 重啟後保留收藏
1. 收藏幾隻神奇寶貝
2. 完全關閉 App
3. 重新啟動 App
4. 驗證：之前收藏的神奇寶貝仍然是 redBall

### 測試 4: 跨頁面即時更新
1. 同時打開 HomePage 和 AllPokemon (使用模擬器的多視窗功能)
2. 在 HomePage 改變收藏狀態
3. 驗證：AllPokemon 頁面立即更新（如果可見）

## 📝 技術要點

### SwiftUI 監聽方式
- 使用 `@ObservedObject` + `@Published`
- 使用 `.onChange(of:)` modifier
- 使用 Combine framework

### UIKit 監聽方式
- 使用 `NotificationCenter`
- 記得在 `deinit` 移除觀察者避免記憶體洩漏

### 單例模式
- `FavoriteManager.shared` 確保全局只有一個實例
- 所有頁面共享同一個資料源

## 🎯 未來擴展

可能的擴展功能：
1. **收藏列表頁面**: 顯示所有已收藏的神奇寶貝
2. **收藏排序**: 按收藏時間或 ID 排序
3. **收藏數量限制**: 例如最多收藏 100 隻
4. **匯出/匯入收藏**: 備份到雲端或其他裝置
5. **收藏動畫**: 添加更豐富的動畫效果
6. **收藏統計**: 顯示收藏的類型分布、總數等

