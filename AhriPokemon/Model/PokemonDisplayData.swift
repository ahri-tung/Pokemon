//
//  PokemonDisplayData.swift
//  AhriPokemon
//
//  Created by 鄒雨彤 on 2025/11/14.
//

import Foundation

// MARK: - Pokemon 顯示資料模型
/// 用於 UI 顯示的 Pokemon 完整資料
/// 包含所有頁面（HomePage, AllPokemon, PokemonDetailView）需要的欄位
struct PokemonDisplayData: Identifiable, Hashable {
    let id: Int
    let name: String
    let types: [String]
    let imageURL: String
    
    // Detail View 需要的額外資料
    let weight: Double        // 體重（公斤）
    let height: Double        // 身高（公尺）
    let hp: Int              // 生命值
    let atk: Int             // 攻擊力
    let def: Int             // 防禦力
    let spd: Int             // 速度
}

