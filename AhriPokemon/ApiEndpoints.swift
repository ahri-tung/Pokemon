//
//  ApiEndpoints.swift
//  AhriPokemon
//
//  Created by 鄒雨彤 on 2025/11/14.
//

import Foundation

struct ApiEndpoints {
    
    static let baseURL = "https://pokeapi.co/api/v2/"
    
    //get HomePage Section1 Featured Pokemon Section
    //- [cite_start]limit: 您想要的數量 (每頁數量) [cite: 1]
    //- [cite_start]offset: 起始位置 (預設為 0) [cite: 1]
    //- Returns: 完整的 API URL 字串
    //- [cite_start]對應 API: GET /pokemon?limit={limit}&offset={offset} [cite: 1]
    static func getPokemonList(limit: Int, offset: Int = 0) -> String {
            return "\(baseURL)pokemon?limit=\(limit)&offset=\(offset)"
        }
    
    
    /**
         取得 Pokemon 詳細資訊
         - [cite_start]Parameter id: Pokemon ID [cite: 1]
         - Returns: 完整的 API URL 字串
         - [cite_start]對應 API: GET /pokemon/{id} [cite: 1]
         */
        static func getPokemonDetail(id: Int) -> String {
            return "\(baseURL)pokemon/\(id)"
        }
        
        //[cite_start]// 根據您的 API.txt [cite: 1]，您也可以在這裡加入其他函式
        
        /**
         [cite_start]取得 Type 列表 [cite: 1]
         */
        static func getTypeList(limit: Int, offset: Int = 0) -> String {
            return "\(baseURL)type?limit=\(limit)&offset=\(offset)"
        }
        
        /**
         [cite_start]取得 Region 列表 [cite: 1]
         */
        static func getRegionList() -> String {
            return "\(baseURL)region/"
        }
        
        /**
         [cite_start]取得 Region 詳細資訊 [cite: 1]
         */
        static func getRegionDetail(id: Int) -> String {
            return "\(baseURL)region/\(id)"
        }
    
    // Search limit = 100000
    static let allPokemonURL = "\(baseURL)pokemon?limit=100000&offset=0"
}
