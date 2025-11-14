//
//  PokemonViewModel.swift
//  AhriPokemon
//
//  Created by 鄒雨彤 on 2025/11/14.
//

import Foundation

// MARK: - Pokemon 顯示資料模型
struct PokemonDisplayData {
    let id: Int
    let name: String
    let types: [String]
    let imageURL: String
}

// MARK: - Pokemon ViewModel (for UIKit)
class PokemonViewModel {
    
    private let networkManager = NetworkManager.shared
    
    // MARK: - 取得前 N 個 Pokemon 的資料
    /**
     取得指定數量的 Pokemon 資料
     - Parameter limit: 要取得的數量
     - Parameter offset: 起始位置（預設為 0）
     - Returns: PokemonDisplayData 陣列
     */
    func fetchPokemons(limit: Int, offset: Int = 0) async throws -> [PokemonDisplayData] {
        // 1. 取得 Pokemon 列表
        let listURL = ApiEndpoints.getPokemonList(limit: limit, offset: offset)
        let listResponse = try await networkManager.fetch(listURL, as: PokemonListResponse.self)
        
        // 2. 並行取得所有 Pokemon 的詳細資料（提升效能）
        let pokemonDetails = try await withThrowingTaskGroup(of: (Int, PokemonDetail).self) { group in
            // 為每個 Pokemon 創建一個並行任務
            for item in listResponse.results {
                guard let id = item.id else { continue }
                
                group.addTask {
                    let detailURL = ApiEndpoints.getPokemonDetail(id: id)
                    let detail = try await self.networkManager.fetch(detailURL, as: PokemonDetail.self)
                    return (id, detail)
                }
            }
            
            // 收集所有結果
            var results: [(Int, PokemonDetail)] = []
            for try await result in group {
                results.append(result)
            }
            return results
        }
        
        // 3. 按照 ID 排序並轉換成 PokemonDisplayData
        let sortedDetails = pokemonDetails.sorted { $0.0 < $1.0 }
        
        let displayData = sortedDetails.map { (_, detail) in
            PokemonDisplayData(
                id: detail.id,
                name: detail.name.uppercased(), // 全部大寫以符合設計
                types: detail.types.map { $0.type.name.capitalized }, // 首字母大寫
                imageURL: detail.sprites.other.officialArtwork.frontDefault
            )
        }
        
        return displayData
    }
    
    // MARK: - 取得單一 Pokemon 詳細資料
    /**
     取得單一 Pokemon 的詳細資料
     - Parameter id: Pokemon ID
     - Returns: PokemonDisplayData
     */
    func fetchPokemonDetail(id: Int) async throws -> PokemonDisplayData {
        let detailURL = ApiEndpoints.getPokemonDetail(id: id)
        let detail = try await networkManager.fetch(detailURL, as: PokemonDetail.self)
        
        return PokemonDisplayData(
            id: detail.id,
            name: detail.name.uppercased(),
            types: detail.types.map { $0.type.name.capitalized },
            imageURL: detail.sprites.other.officialArtwork.frontDefault
        )
    }
}
