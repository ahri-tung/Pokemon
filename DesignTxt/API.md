API 規格(https://pokeapi.co)

Base URL
https://pokeapi.co/api/v2



需要實作的 Endpoints

1. Pokemon 相關

取得 Pokemon 列表

GET /pokemon?limit={limit}&offset={offset}
參數：

limit: 每頁數量（建議：20）
offset: 起始位置（用於分頁）
取得 Pokemon 詳細資訊

GET /pokemon/{id}
路徑參數：

id: Pokemon ID
2. Type 相關

取得 Type 列表
GET /type?limit={limit}&offset={offset}
3. Region 相關

取得 Region 列表

GET /region
取得 Region 詳細資訊

GET /region/{id}
需顯示：

Region 名稱
地點數量（locations count）
