//
//  ApiEndpoints.swift
//  AhriPokemon
//
//  Created by 鄒雨彤 on 2025/11/14.
//

import Foundation

// MARK: - API Endpoints
/// PokeAPI 的所有端點管理
struct ApiEndpoints {
    
    static let baseURL = "https://pokeapi.co/api/v2/"
    
    // MARK: - Pokemon Endpoints
    
    /**
     取得 Pokemon 列表
     - Parameter limit: 每頁數量
     - Parameter offset: 起始位置（預設為 0）
     - Returns: 完整的 API URL 字串
     - API: `GET /pokemon?limit={limit}&offset={offset}`
     */
    static func getPokemonList(limit: Int, offset: Int = 0) -> String {
        return "\(baseURL)pokemon?limit=\(limit)&offset=\(offset)"
    }
    
    /**
     取得 Pokemon 詳細資訊
     - Parameter id: Pokemon ID
     - Returns: 完整的 API URL 字串
     - API: `GET /pokemon/{id}`
     */
    static func getPokemonDetail(id: Int) -> String {
        return "\(baseURL)pokemon/\(id)"
    }
    
    /**
     取得所有 Pokemon（用於搜尋功能）
     - Note: limit 設為 100000 以獲取所有 Pokemon
     */
    static let allPokemonURL = "\(baseURL)pokemon?limit=100000&offset=0"
    
    // MARK: - Type Endpoints
    
    /**
     取得 Type 列表
     - Parameter limit: 每頁數量（預設 50）
     - Parameter offset: 起始位置（預設 0）
     - Returns: 完整的 API URL 字串
     - API: `GET /type?limit={limit}&offset={offset}`
     */
    static func getTypeList(limit: Int = 50, offset: Int = 0) -> String {
        return "\(baseURL)type?limit=\(limit)&offset=\(offset)"
    }
    
    // MARK: - Region Endpoints
    
    /**
     取得 Region 列表
     - Returns: 完整的 API URL 字串
     - API: `GET /region`
     */
    static func getRegionList() -> String {
        return "\(baseURL)region/"
    }
    
    /**
     取得 Region 詳細資訊
     - Parameter id: Region ID
     - Returns: 完整的 API URL 字串
     - API: `GET /region/{id}`
     */
    static func getRegionDetail(id: Int) -> String {
        return "\(baseURL)region/\(id)"
    }
}
