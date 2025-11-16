//
//  PokemonDisplayData.swift
//  AhriPokemon
//
//  Created by 鄒雨彤 on 2025/11/14.
//

import Foundation

// MARK: - Pokemon 顯示資料模型
/// 用於 UI 顯示的 Pokemon 資料
struct PokemonDisplayData: Identifiable, Hashable {
    let id: Int
    let name: String
    let types: [String]
    let imageURL: String
}

