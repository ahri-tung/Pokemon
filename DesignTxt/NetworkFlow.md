# 📡 網路請求流程圖

## 實際使用中的 API 端點

### 1️⃣ **獲取 Pokemon 列表並顯示在首頁**

```
用戶打開 App
    ↓
HomePage.viewDidLoad()
    ↓
HomeViewModel.fetchFeaturedPokemons()
    ↓
PokemonService.fetchPokemons(limit: 9, offset: 0)
    ↓
┌─────────────────────────────────────────────────────────────────┐
│ 第一次 API 請求：獲取 Pokemon 名單                                │
├─────────────────────────────────────────────────────────────────┤
│ 方法: ApiEndpoints.getPokemonList(limit: 9, offset: 0)          │
│ API:  GET https://pokeapi.co/api/v2/pokemon?limit=9&offset=0    │
│                                                                   │
│ 回傳資料 (APIListResponse<APIListItem>):                         │
│ {                                                                 │
│   "count": 1000,                                                  │
│   "results": [                                                    │
│     { "name": "bulbasaur", "url": ".../pokemon/1/" },            │
│     { "name": "ivysaur",   "url": ".../pokemon/2/" },            │
│     { "name": "venusaur",  "url": ".../pokemon/3/" },            │
│     ...                                                           │
│   ]                                                               │
│ }                                                                 │
└─────────────────────────────────────────────────────────────────┘
    ↓
┌─────────────────────────────────────────────────────────────────┐
│ 第二次 API 請求：獲取每個 Pokemon 的詳細資料（並行執行 9 次）     │
├─────────────────────────────────────────────────────────────────┤
│ 方法: ApiEndpoints.getPokemonDetail(id: 1)                       │
│ API:  GET https://pokeapi.co/api/v2/pokemon/1                    │
│                                                                   │
│ 回傳資料 (PokemonDetail):                                         │
│ {                                                                 │
│   "id": 1,                                                        │
│   "name": "bulbasaur",                                            │
│   "types": [                                                      │
│     { "type": { "name": "grass" } },                              │
│     { "type": { "name": "poison" } }                              │
│   ],                                                              │
│   "sprites": {                                                    │
│     "other": {                                                    │
│       "official-artwork": {                                       │
│         "front_default": "https://...image.png"                   │
│       }                                                           │
│     }                                                             │
│   }                                                               │
│ }                                                                 │
└─────────────────────────────────────────────────────────────────┘
    ↓
┌─────────────────────────────────────────────────────────────────┐
│ 資料轉換：PokemonDetail → PokemonDisplayData                     │
├─────────────────────────────────────────────────────────────────┤
│ PokemonDisplayData {                                              │
│   id: 1,                                                          │
│   name: "BULBASAUR",           // 轉大寫                          │
│   types: ["Grass", "Poison"],  // 簡化並首字母大寫                │
│   imageURL: "https://...image.png" // 提取圖片網址                │
│ }                                                                 │
└─────────────────────────────────────────────────────────────────┘
    ↓
回傳給 HomeViewModel
    ↓
HomePage 顯示在 PokemonGroupCell 中
```

---

### 2️⃣ **獲取 Pokemon 類型列表**

```
用戶打開 App
    ↓
HomePage.viewDidLoad()
    ↓
HomeViewModel.fetchPokemonTypes()
    ↓
PokemonService.fetchTypes()
    ↓
┌─────────────────────────────────────────────────────────────────┐
│ API 請求：獲取類型列表                                            │
├─────────────────────────────────────────────────────────────────┤
│ 方法: ApiEndpoints.getTypeList(limit: 50, offset: 0)            │
│ API:  GET https://pokeapi.co/api/v2/type?limit=50&offset=0      │
│                                                                   │
│ 回傳資料 (APIListResponse<APIListItem>):                         │
│ {                                                                 │
│   "count": 20,                                                    │
│   "results": [                                                    │
│     { "name": "normal",   "url": ".../type/1/" },                │
│     { "name": "fighting", "url": ".../type/2/" },                │
│     { "name": "flying",   "url": ".../type/3/" },                │
│     ...                                                           │
│   ]                                                               │
│ }                                                                 │
└─────────────────────────────────────────────────────────────────┘
    ↓
┌─────────────────────────────────────────────────────────────────┐
│ 資料轉換：提取名稱並排序                                          │
├─────────────────────────────────────────────────────────────────┤
│ ["bug", "dark", "dragon", "electric", "fairy", ...]              │
└─────────────────────────────────────────────────────────────────┘
    ↓
回傳給 HomeViewModel
    ↓
HomePage 顯示在 TypeCell 中
```

---

## 📊 目前實際使用的 API 端點總覽

| 端點 | URL | 用途 | 使用位置 |
|------|-----|------|----------|
| `getPokemonList` | `/pokemon?limit={limit}&offset={offset}` | 獲取 Pokemon 列表 | PokemonService.fetchPokemons() |
| `getPokemonDetail` | `/pokemon/{id}` | 獲取單個 Pokemon 詳細資料 | PokemonService.fetchPokemons() |
| `getTypeList` | `/type?limit={limit}&offset={offset}` | 獲取類型列表 | PokemonService.fetchTypes() |

## 🗑️ 已刪除的未使用端點

- ❌ `allPokemonURL` - 未使用
- ❌ `getRegionList()` - 未使用
- ❌ `getRegionDetail()` - 未使用
- ❌ `PokemonService.fetchPokemonDetail()` - 未使用（重複功能）

## 📈 性能優化

**並行請求**：在獲取 Pokemon 列表時，使用 `withThrowingTaskGroup` 並行獲取 9 個 Pokemon 的詳細資料，提升載入速度。

**資料轉換**：在 Service 層將複雜的 `PokemonDetail` 轉換為簡單的 `PokemonDisplayData`，UI 層只需要處理簡化的資料結構。

