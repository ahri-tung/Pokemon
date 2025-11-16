//
//  PokemonService.swift
//  AhriPokemon
//
//  Created by 鄒雨彤 on 2025/11/14.
//

import Foundation

// MARK: - Pokemon Service
/// 負責 Pokemon 相關的網路請求（只處理 API 請求，不做資料轉換）
class PokemonService {
    
    private let networkManager = NetworkManager.shared
    
    // MARK: - 取得 Pokemon 總數
    /**
     從 API 取得 Pokemon 總數
     - Returns: Pokemon 總數
     */
    func fetchPokemonCount() async throws -> Int {
        let url = ApiEndpoints.getPokemonList(limit: 1, offset: 0)
        let response = try await networkManager.fetch(url, as: APIListResponse<APIListItem>.self)
        return response.count ?? 0
    }
    
    // MARK: - 取得單個 Pokemon 詳細資料
    /**
     取得指定 ID 的 Pokemon 詳細資料
     - Parameter id: Pokemon ID
     - Returns: PokemonDetail（API 原始資料）
     */
    func fetchPokemonDetail(id: Int) async throws -> PokemonDetail {
        let detailURL = ApiEndpoints.getPokemonDetail(id: id)
        let detail = try await networkManager.fetch(detailURL, as: PokemonDetail.self)
        return detail
    }
    
    // MARK: - 取得 Pokemon 列表
    /**
     取得指定數量的 Pokemon 資料
     - Parameter limit: 要取得的數量
     - Parameter offset: 起始位置（預設為 0）
     - Returns: PokemonDetail 陣列（API 原始資料）
     */
    func fetchPokemons(limit: Int, offset: Int = 0) async throws -> [PokemonDetail] {
        // 1. 取得 Pokemon 列表
        let listURL = ApiEndpoints.getPokemonList(limit: limit, offset: offset)
        let listResponse = try await networkManager.fetch(listURL, as: APIListResponse<APIListItem>.self)
        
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
        
        // 3. 按照 ID 排序並返回
        let sortedDetails = pokemonDetails.sorted { $0.0 < $1.0 }.map { $0.1 }
        
        return sortedDetails
    }
    
    // MARK: - 取得 Pokemon 類型列表
    /**
     從 API 獲取所有 Pokemon 類型
     - Parameter limit: 要取得的數量（預設 50）
     - Parameter offset: 起始位置（預設 0）
     - Returns: APIListResponse<APIListItem>（API 原始資料）
     */
    func fetchTypes(limit: Int = 50, offset: Int = 0) async throws -> APIListResponse<APIListItem> {
        let url = ApiEndpoints.getTypeList(limit: limit, offset: offset)
        let response = try await networkManager.fetch(url, as: APIListResponse<APIListItem>.self)
        
        return response
    }
    
    // MARK: - 資料轉換
    /**
     轉換：PokemonDetail -> PokemonDisplayData
     - Parameter detail: API 原始資料
     - Returns: UI 顯示用的資料
     */
    func convertToDisplayData(_ detail: PokemonDetail) -> PokemonDisplayData {
        return PokemonDisplayData(
            id: detail.id,
            name: detail.name.uppercased(),
            types: detail.types.map { $0.type.name.capitalized },
            imageURL: detail.sprites.other.officialArtwork.frontDefault,
            weight: formatWeight(detail.weight),
            height: formatHeight(detail.height),
            hp: extractStat(from: detail.stats, statName: "hp"),
            atk: extractStat(from: detail.stats, statName: "attack"),
            def: extractStat(from: detail.stats, statName: "defense"),
            spd: extractStat(from: detail.stats, statName: "speed")
        )
    }
    
    // MARK: - Private Helper Methods
    
    /**
     格式化體重（百克轉公斤）
     - Parameter weight: API 回傳的體重值（單位：百克）
     - Returns: 格式化後的體重（公斤）
     */
    private func formatWeight(_ weight: Int) -> Double {
        return Double(weight) / 10.0
    }
    
    /**
     格式化身高（分米轉公尺）
     - Parameter height: API 回傳的身高值（單位：分米）
     - Returns: 格式化後的身高（公尺）
     */
    private func formatHeight(_ height: Int) -> Double {
        return Double(height) / 10.0
    }
    
    /**
     從能力值陣列中提取指定的能力值
     - Parameter stats: API 回傳的能力值陣列
     - Parameter statName: 能力值名稱（hp, attack, defense, speed 等）
     - Returns: 能力值，找不到則返回 0
     */
    private func extractStat(from stats: [StatElement], statName: String) -> Int {
        return stats.first { $0.stat.name == statName }?.baseStat ?? 0
    }
    
    /**
     批量轉換：[PokemonDetail] -> [PokemonDisplayData]
     - Parameter details: API 原始資料陣列
     - Returns: UI 顯示用的資料陣列
     */
    func convertToDisplayData(_ details: [PokemonDetail]) -> [PokemonDisplayData] {
        return details.map { convertToDisplayData($0) }
    }
    
    // MARK: - 取得 Region 列表
    /**
     從 API 獲取 Region 列表並取得詳細資料
     - Parameter limit: 要取得的數量（預設 6）
     - Returns: RegionDetail 陣列（包含地區名稱和 locations 數量）
     */
    func fetchRegions(limit: Int = 6) async throws -> [RegionDetail] {
        // 1. 取得 Region 列表
        let listURL = ApiEndpoints.getRegionList()
        let listResponse = try await networkManager.fetch(listURL, as: APIListResponse<APIListItem>.self)
        
        // 2. 只取前 limit 個 Region
        let limitedResults = Array(listResponse.results.prefix(limit))
        
        // 3. 並行取得所有 Region 的詳細資料
        let regionDetails = try await withThrowingTaskGroup(of: (Int, RegionDetail).self) { group in
            for item in limitedResults {
                guard let id = item.id else { continue }
                
                group.addTask {
                    let detailURL = ApiEndpoints.getRegionDetail(id: id)
                    let detail = try await self.networkManager.fetch(detailURL, as: RegionDetail.self)
                    return (id, detail)
                }
            }
            
            // 收集所有結果
            var results: [(Int, RegionDetail)] = []
            for try await result in group {
                results.append(result)
            }
            return results
        }
        
        // 4. 按照 ID 排序並返回
        let sortedDetails = regionDetails.sorted { $0.0 < $1.0 }.map { $0.1 }
        
        return sortedDetails
    }
}

