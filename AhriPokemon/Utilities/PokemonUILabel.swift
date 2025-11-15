//
//  PokemonUI.swift
//  AhriPokemon
//
//  Created by Ahri on 2025/11/15.
//

import UIKit

// MARK: - Pokemon UI 工具類
/// 提供 Pokemon 相關的 UI 元件創建方法（與 AppColor 風格一致）
struct PokemonUILabel {
    
    // MARK: - Type Label Creation
    
    /**
     創建 Pokemon 類型標籤
     - Parameter type: Pokemon 類型名稱
     - Parameter fontSize: 字體大小（預設 10）
     - Parameter cornerRadius: 圓角半徑（預設 6）
     - Returns: 設定好樣式的 UILabel
     */
    static func createTypeLabel(
        type: String,
        fontSize: CGFloat = 10,
        cornerRadius: CGFloat = 6
    ) -> UILabel {
        let label = UILabel()
        label.text = type
        label.font = UIFont.systemFont(ofSize: fontSize, weight: .medium)
        label.textColor = .white
        label.textAlignment = .center
        label.layer.cornerRadius = cornerRadius
        label.clipsToBounds = true
        label.backgroundColor = AppColor.colorForType(type)
        
        return label
    }
    
    /**
     配置現有 Label 為 Pokemon 類型標籤樣式
     - Parameter label: 要配置的 UILabel
     - Parameter type: Pokemon 類型名稱
     - Parameter fontSize: 字體大小（預設 10）
     - Parameter cornerRadius: 圓角半徑（預設 6）
     */
    static func configureTypeLabel(
        _ label: UILabel,
        type: String,
        fontSize: CGFloat = 10,
        cornerRadius: CGFloat = 6
    ) {
        label.text = type
        label.font = UIFont.systemFont(ofSize: fontSize, weight: .medium)
        label.textColor = .white
        label.textAlignment = .center
        label.layer.cornerRadius = cornerRadius
        label.clipsToBounds = true
        label.backgroundColor = AppColor.colorForType(type)
    }
}

