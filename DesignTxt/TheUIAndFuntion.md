Pokemon iOS App 面試題目：
https://hackmd.io/@penpeer-iOS/rkM-noWx-x#3-詳細頁


必須使用的技術

語言: Swift
UI 框架:
一.HomePage: 必須使用 UIKit，
1. HomePage
此頁面需以 UIKit 實作，並包含三個主要 Section：
1.Featured Pokémon
2.Types
3.Regions
https://hackmd.io/_uploads/B1YTr4XlZx.png

Featured Pokemon Section
1)固定取前9個結果，一排顯示3個，可左右滑動。
2)需顯示其圖片、編號、名稱、屬性、收藏此寶可夢與否。
3)點擊cell右側可收藏/取消收藏。
4)收藏狀態儲存於本地即可（可使用 UserDefaults）。

Types Section
1)從API取得所有types並顯示，可左右滑動。

Regions Section
2)固定取前6個結果，不可滑動，以靜態方式呈現。


2. 列表頁

    點擊首頁 Featured Pokémon Section 的「See more」後進入此頁面。
    此頁面需以 SwiftUI 實作。
    須具備 分頁載入（pagination）機制，每次載入 20 筆 Pokémon 資料。
    支援向下滾動自動載入更多內容。
https://hackmd.io/_uploads/HJ3ISNmebl.png
3. 詳細頁

寶可夢詳細頁，排版請依照片進行實作。
此頁面需以 SwiftUI 實作。
https://hackmd.io/_uploads/rySy8VQgbg.png



2.列表頁: 必須使用 SwiftUI
3.詳細頁 : 必須使用 SwiftUI



建議使用的技術
Auto Layout: SnapKit（UIKit）或原生 SwiftUI 佈局
數據持久化: UserDefaults（收藏功能）或其他方式



