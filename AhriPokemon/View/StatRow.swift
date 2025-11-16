//
//  StatRow.swift
//  AhriPokemon
//
//  Created by Ahri on 2025/11/16.
//

import SwiftUI

// 能力值行組件
struct StatRow: View {
    let screenWidth = UIScreen.main.bounds.width
    let label: String
    let value: Int
    let maxValue: Int
    let color: Color
    
    var body: some View {
        HStack{
            Text(label)
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(.gray)
                .frame(width: 50, alignment: .leading)
            
            Spacer()
            
            ZStack(alignment: .leading) {
                // 背景條
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.gray.opacity(0.2))
                    .frame(height: 16)
                
                // 進度條
                RoundedRectangle(cornerRadius: 10)
                    .fill(color)
                    .frame(width: CGFloat(value) / CGFloat(maxValue) * 180, height: 16)

                Text("\(value)/\(maxValue)")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(.black)
                    .frame(width: screenWidth/1.4, height: 24, alignment: .center)
            }
            .frame(width: screenWidth/1.4)
        }
    }
}
