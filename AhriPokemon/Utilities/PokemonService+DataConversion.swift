//
//  PokemonService+DataConversion.swift
//  AhriPokemon
//
//  Created by 鄒雨彤 on 2025/11/16.
//

import Foundation

// MARK: - PokemonService Data Conversion Extension
/// 負責 PokemonDetail 到 PokemonDisplayData 的資料轉換
extension PokemonService {
    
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
    
    /**
     批量轉換：[PokemonDetail] -> [PokemonDisplayData]
     - Parameter details: API 原始資料陣列
     - Returns: UI 顯示用的資料陣列
     */
    func convertToDisplayData(_ details: [PokemonDetail]) -> [PokemonDisplayData] {
        return details.map { convertToDisplayData($0) }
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
}

