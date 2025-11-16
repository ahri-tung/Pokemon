//
//  PokemonDetail.swift
//  AhriPokemon
//
//  Created by 鄒雨彤 on 2025/11/14.
//

import Foundation


// 3. 詳細資料 API 的回應
struct PokemonDetail: Codable {
    let id: Int
    let name: String // <-- 根據 JSON，我們可以加入 name
    let types: [TypeElement]
    let sprites: SpriteInfo
    let height: Int // 身高（單位：分米，需除以 10 轉為公尺）
    let weight: Int // 體重（單位：百克，需除以 10 轉為公斤）
    let stats: [StatElement] // 能力值
}

// 4. "types" 陣列中的項目
struct TypeElement: Codable {
    let slot: Int
    let type: TypeInfo
}

// 5. "type" 物件
struct TypeInfo: Codable {
    let name: String
}

// 6. "sprites" 物件 (圖片)
struct SpriteInfo: Codable {
    let other: OtherSprites
}

// 7. "other" 物件
struct OtherSprites: Codable {
    // 官方美術圖
    let officialArtwork: OfficialArtwork

    enum CodingKeys: String, CodingKey {
        case officialArtwork = "official-artwork"
    }
}

// 8. "officialArtwork" 物件
struct OfficialArtwork: Codable {
    // 圖片 URL 在這裡
    // NetworkManager 使用 .convertFromSnakeCase，所以要用 camelCase
    let frontDefault: String
}

// MARK: - Stats Types

// 9. "stats" 陣列中的項目
struct StatElement: Codable {
    let baseStat: Int
    let stat: StatInfo
}

// 10. "stat" 物件
struct StatInfo: Codable {
    let name: String
}

// MARK: - Region Types

// 9. Region 詳細資料 API 的回應
struct RegionDetail: Codable {
    let id: Int
    let name: String
    let locations: [LocationInfo]
}

// 10. Location 資訊
struct LocationInfo: Codable {
    let name: String
    let url: String
}
