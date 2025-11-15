//
//  PokemonCard.swift
//  AhriPokemon
//
//  Created by Ahri on 2025/11/15.
//

import SwiftUI

struct PokemonCard: View {
    // MARK: - Properties
    let pokemonName: String
    let pokemonNumber: String
    let types: [String]
    let imageUrl: String?
    let isFavorite: Bool
    
    var body: some View {
        HStack(spacing: 16) {
            // 左側 - 寶可夢圖片
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemGray5))
                    .frame(width: 80, height: 80)
                
                // TODO: 之後替換成實際圖片
                Image(systemName: "questionmark")
                    .font(.system(size: 30))
                    .foregroundColor(.gray)
            }
            
            // 中間 - 寶可夢資訊
            VStack(alignment: .leading, spacing: 6) {
                Text(pokemonName)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.black)
                
                Text(pokemonNumber)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundColor(.gray)
                
                // 類型標籤
                HStack(spacing: 8) {
                    ForEach(types, id: \.self) { type in
                        Text(type)
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color(AppColor.colorForType(type)))
                            .cornerRadius(12)
                    }
                }
            }
            
            Spacer()
            
            // 右側 - 寶貝球圖標
            Image(isFavorite ? "redBall" : "greyBall")
                .resizable()
                .frame(width: 32, height: 32)
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 2)
    }
}

#Preview {
    VStack(spacing: 16) {
        // Bulbasaur 範例
        PokemonCard(
            pokemonName: "Bulbasaur",
            pokemonNumber: "#1",
            types: ["Grass", "Poison"],
            imageUrl: nil,
            isFavorite: false
        )
        
        // Charmander 範例
        PokemonCard(
            pokemonName: "Charmander",
            pokemonNumber: "#4",
            types: ["Fire"],
            imageUrl: nil,
            isFavorite: true
        )
        
        // Charizard 範例
        PokemonCard(
            pokemonName: "Charizard",
            pokemonNumber: "#6",
            types: ["Fire", "Flying"],
            imageUrl: nil,
            isFavorite: false
        )
    }
    .padding()
    .background(Color(.systemGray6))
}
