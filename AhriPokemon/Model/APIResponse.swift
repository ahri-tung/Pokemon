//
//  APIResponse.swift
//  AhriPokemon
//
//  Created by 鄒雨彤 on 2025/11/14.
//

import Foundation

// MARK: - 通用 API 列表回應
/// PokeAPI 的標準列表回應格式
struct APIListResponse<T: Codable>: Codable {
    let count: Int?
    let next: String?
    let previous: String?
    let results: [T]
}

// MARK: - 通用 API 列表項目
/// PokeAPI 的標準列表項目格式（包含 name 和 url）
struct APIListItem: Codable, Identifiable {
    let name: String
    let url: String
    
    // 從 URL 中提取 ID（例如："https://pokeapi.co/api/v2/pokemon/1/" -> 1）
    var id: Int? {
        let parts = url.split(separator: "/")
        if let idString = parts.last {
            return Int(idString)
        }
        return nil
    }
}

