//
//  ApiEndpointsTests.swift
//  AhriPokemonTests
//
//  Created by Unit Test on 2025/11/16.
//

import Testing
@testable import AhriPokemon
import Foundation

/// ApiEndpoints 單元測試
/// 測試所有 API 端點的 URL 生成是否正確
@Suite("ApiEndpoints 測試")
struct ApiEndpointsTests {
    
    // MARK: - Base URL Tests
    
    /// 測試基礎 URL 是否正確
    @Test("基礎 URL 正確性")
    func baseURL() {
        let expectedBaseURL = "https://pokeapi.co/api/v2/"
        #expect(ApiEndpoints.baseURL == expectedBaseURL)
    }
    
    // MARK: - Pokemon Endpoints Tests
    
    /// 測試取得 Pokemon 列表的端點（使用預設 offset）
    @Test("Pokemon 列表 URL - 預設 offset")
    func getPokemonListWithDefaultOffset() {
        let url = ApiEndpoints.getPokemonList(limit: 20)
        let expectedURL = "https://pokeapi.co/api/v2/pokemon?limit=20&offset=0"
        #expect(url == expectedURL)
    }
    
    /// 測試取得 Pokemon 列表的端點（使用自定義 offset）
    @Test("Pokemon 列表 URL - 自定義 offset")
    func getPokemonListWithCustomOffset() {
        let url = ApiEndpoints.getPokemonList(limit: 50, offset: 100)
        let expectedURL = "https://pokeapi.co/api/v2/pokemon?limit=50&offset=100"
        #expect(url == expectedURL)
    }
    
    /// 測試取得 Pokemon 列表的端點（邊界值測試）
    @Test("Pokemon 列表 URL - 邊界值測試", arguments: [
        (limit: 0, offset: 0, expected: "https://pokeapi.co/api/v2/pokemon?limit=0&offset=0"),
        (limit: 10000, offset: 50000, expected: "https://pokeapi.co/api/v2/pokemon?limit=10000&offset=50000")
    ])
    func getPokemonListWithBoundaryValues(limit: Int, offset: Int, expected: String) {
        let url = ApiEndpoints.getPokemonList(limit: limit, offset: offset)
        #expect(url == expected)
    }
    
    /// 測試取得 Pokemon 詳細資訊的端點
    @Test("Pokemon 詳細資訊 URL - 皮卡丘")
    func getPokemonDetail() {
        let url = ApiEndpoints.getPokemonDetail(id: 25)
        let expectedURL = "https://pokeapi.co/api/v2/pokemon/25"
        #expect(url == expectedURL)
    }
    
    /// 測試取得 Pokemon 詳細資訊的端點（不同的 ID）
    @Test("Pokemon 詳細資訊 URL - 參數化測試", arguments: [
        (id: 1, name: "Bulbasaur"),
        (id: 151, name: "Mew"),
        (id: 1000, name: "Large ID")
    ])
    func getPokemonDetailWithDifferentIDs(id: Int, name: String) {
        let url = ApiEndpoints.getPokemonDetail(id: id)
        let expectedURL = "https://pokeapi.co/api/v2/pokemon/\(id)"
        #expect(url == expectedURL)
    }
    
    /// 測試取得所有 Pokemon 的端點
    @Test("所有 Pokemon URL")
    func allPokemonURL() {
        let expectedURL = "https://pokeapi.co/api/v2/pokemon?limit=100000&offset=0"
        #expect(ApiEndpoints.allPokemonURL == expectedURL)
    }
    
    // MARK: - Type Endpoints Tests
    
    /// 測試取得 Type 列表的端點（使用預設參數）
    @Test("Type 列表 URL - 預設參數")
    func getTypeListWithDefaultParameters() {
        let url = ApiEndpoints.getTypeList()
        let expectedURL = "https://pokeapi.co/api/v2/type?limit=50&offset=0"
        #expect(url == expectedURL)
    }
    
    /// 測試取得 Type 列表的端點（使用自定義參數）
    @Test("Type 列表 URL - 自定義參數")
    func getTypeListWithCustomParameters() {
        let url = ApiEndpoints.getTypeList(limit: 20, offset: 10)
        let expectedURL = "https://pokeapi.co/api/v2/type?limit=20&offset=10"
        #expect(url == expectedURL)
    }
    
    /// 測試取得 Type 列表的端點（只自定義 limit）
    @Test("Type 列表 URL - 只自定義 limit")
    func getTypeListWithCustomLimitOnly() {
        let url = ApiEndpoints.getTypeList(limit: 100)
        let expectedURL = "https://pokeapi.co/api/v2/type?limit=100&offset=0"
        #expect(url == expectedURL)
    }
    
    // MARK: - Region Endpoints Tests
    
    /// 測試取得 Region 列表的端點
    @Test("Region 列表 URL")
    func getRegionList() {
        let url = ApiEndpoints.getRegionList()
        let expectedURL = "https://pokeapi.co/api/v2/region/"
        #expect(url == expectedURL)
    }
    
    /// 測試取得 Region 詳細資訊的端點
    @Test("Region 詳細資訊 URL - 單一地區")
    func getRegionDetail() {
        let url = ApiEndpoints.getRegionDetail(id: 1)
        let expectedURL = "https://pokeapi.co/api/v2/region/1"
        #expect(url == expectedURL)
    }
    
    /// 測試取得 Region 詳細資訊的端點（不同的 ID）
    @Test("Region 詳細資訊 URL - 參數化測試", arguments: [
        (id: 1, name: "Kanto"),
        (id: 2, name: "Johto"),
        (id: 3, name: "Hoenn")
    ])
    func getRegionDetailWithDifferentIDs(id: Int, name: String) {
        let url = ApiEndpoints.getRegionDetail(id: id)
        let expectedURL = "https://pokeapi.co/api/v2/region/\(id)"
        #expect(url == expectedURL)
    }
    
    // MARK: - URL 格式驗證測試
    
    /// 測試生成的 URL 是否為有效的 URL 格式
    @Test("所有生成的 URL 格式有效", arguments: [
        "getPokemonList",
        "getPokemonDetail",
        "allPokemonURL",
        "getTypeList",
        "getRegionList",
        "getRegionDetail"
    ])
    func generatedURLsAreValid(endpoint: String) {
        let urlString: String
        switch endpoint {
        case "getPokemonList":
            urlString = ApiEndpoints.getPokemonList(limit: 20)
        case "getPokemonDetail":
            urlString = ApiEndpoints.getPokemonDetail(id: 1)
        case "allPokemonURL":
            urlString = ApiEndpoints.allPokemonURL
        case "getTypeList":
            urlString = ApiEndpoints.getTypeList()
        case "getRegionList":
            urlString = ApiEndpoints.getRegionList()
        case "getRegionDetail":
            urlString = ApiEndpoints.getRegionDetail(id: 1)
        default:
            urlString = ""
        }
        
        #expect(URL(string: urlString) != nil)
    }
    
    /// 測試所有 URL 都使用 HTTPS 協議
    @Test("所有 URL 使用 HTTPS 協議")
    func allURLsUseHTTPS() {
        let urls = [
            ApiEndpoints.getPokemonList(limit: 20),
            ApiEndpoints.getPokemonDetail(id: 1),
            ApiEndpoints.allPokemonURL,
            ApiEndpoints.getTypeList(),
            ApiEndpoints.getRegionList(),
            ApiEndpoints.getRegionDetail(id: 1)
        ]
        
        for urlString in urls {
            #expect(urlString.hasPrefix("https://"))
        }
    }
    
    /// 測試所有 URL 都包含正確的域名
    @Test("所有 URL 包含正確域名")
    func allURLsContainCorrectDomain() {
        let urls = [
            ApiEndpoints.getPokemonList(limit: 20),
            ApiEndpoints.getPokemonDetail(id: 1),
            ApiEndpoints.allPokemonURL,
            ApiEndpoints.getTypeList(),
            ApiEndpoints.getRegionList(),
            ApiEndpoints.getRegionDetail(id: 1)
        ]
        
        let expectedDomain = "pokeapi.co"
        
        for urlString in urls {
            #expect(urlString.contains(expectedDomain))
        }
    }
}

