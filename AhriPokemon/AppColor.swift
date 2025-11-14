//
//  AppColor.swift
//  AhriPokemon
//
//  Created by Ahri on 2025/11/14.
//

import UIKit

struct AppColor {
    // MARK: - Pokemon Type Colors
    static let grassType = UIColor(red: 0.48, green: 0.78, blue: 0.27, alpha: 1.0)
    static let poisonType = UIColor(red: 0.64, green: 0.25, blue: 0.64, alpha: 1.0)
    static let fireType = UIColor(red: 0.93, green: 0.51, blue: 0.19, alpha: 1.0)
    static let waterType = UIColor(red: 0.25, green: 0.53, blue: 0.96, alpha: 1.0)
    static let bugType = UIColor(red: 0.65, green: 0.75, blue: 0.13, alpha: 1.0)
    static let normalType = UIColor(red: 0.65, green: 0.65, blue: 0.47, alpha: 1.0)
    static let electricType = UIColor(red: 0.98, green: 0.82, blue: 0.18, alpha: 1.0)
    static let groundType = UIColor(red: 0.89, green: 0.75, blue: 0.42, alpha: 1.0)
    static let fairyType = UIColor(red: 0.95, green: 0.59, blue: 0.76, alpha: 1.0)
    static let fightingType = UIColor(red: 0.75, green: 0.19, blue: 0.16, alpha: 1.0)
    static let psychicType = UIColor(red: 0.98, green: 0.33, blue: 0.45, alpha: 1.0)
    static let rockType = UIColor(red: 0.72, green: 0.63, blue: 0.39, alpha: 1.0)
    static let ghostType = UIColor(red: 0.44, green: 0.35, blue: 0.60, alpha: 1.0)
    static let iceType = UIColor(red: 0.40, green: 0.85, blue: 0.87, alpha: 1.0)
    static let dragonType = UIColor(red: 0.44, green: 0.22, blue: 0.98, alpha: 1.0)
    static let darkType = UIColor(red: 0.44, green: 0.35, blue: 0.29, alpha: 1.0)
    static let steelType = UIColor(red: 0.73, green: 0.73, blue: 0.82, alpha: 1.0)
    static let flyingType = UIColor(red: 0.66, green: 0.70, blue: 0.95, alpha: 1.0)
    
    // MARK: - Helper Method
    static func colorForType(_ type: String) -> UIColor {
        switch type.lowercased() {
        case "grass": return grassType
        case "poison": return poisonType
        case "fire": return fireType
        case "water": return waterType
        case "bug": return bugType
        case "normal": return normalType
        case "electric": return electricType
        case "ground": return groundType
        case "fairy": return fairyType
        case "fighting": return fightingType
        case "psychic": return psychicType
        case "rock": return rockType
        case "ghost": return ghostType
        case "ice": return iceType
        case "dragon": return dragonType
        case "dark": return darkType
        case "steel": return steelType
        case "flying": return flyingType
        default: return .systemGray
        }
    }
}
