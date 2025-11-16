//
//  PokemonCard.swift
//  AhriPokemon
//
//  Created by Ahri on 2025/11/15.
//

import SwiftUI

struct PokemonCard: View {
    // MARK: - Properties
    let pokemonId: Int
    let pokemonName: String
    let pokemonNumber: String
    let types: [String]
    let imageUrl: String?
    
    // MARK: - State
    @State private var isFavorite: Bool
    @ObservedObject private var favoriteManager = FavoriteManager.shared
    
    // MARK: - Initializer
    init(pokemonId: Int, pokemonName: String, pokemonNumber: String, types: [String], imageUrl: String?) {
        self.pokemonId = pokemonId
        self.pokemonName = pokemonName
        self.pokemonNumber = pokemonNumber
        self.types = types
        self.imageUrl = imageUrl
        // 從 FavoriteManager 讀取初始狀態
        self._isFavorite = State(initialValue: FavoriteManager.shared.isFavorited(id: pokemonId))
    }
    
    var body: some View {
        HStack(spacing: 16) {
            // 左側 - 寶可夢圖片
            AsyncImageView(
                url: imageUrl,
                width: 80,
                height: 80
            )
            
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
            
            // 右側 - 寶貝球按鈕
            Button(action: {
                // 切換收藏狀態
                isFavorite = FavoriteManager.shared.toggleFavorite(id: pokemonId)
            }) {
                Image(isFavorite ? "redBall" : "greyBall")
                    .resizable()
                    .frame(width: 32, height: 30)
            }
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 2)
        .onChange(of: favoriteManager.favoriteIds) { _ in
            // 當 FavoriteManager 的收藏狀態改變時，更新本地狀態
            isFavorite = favoriteManager.isFavorited(id: pokemonId)
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        // Bulbasaur 範例（有圖片）
        PokemonCard(
            pokemonId: 1,
            pokemonName: "BULBASAUR",
            pokemonNumber: "#1",
            types: ["Grass", "Poison"],
            imageUrl: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/1.png"
        )
        
        // Charmander 範例（有圖片）
        PokemonCard(
            pokemonId: 4,
            pokemonName: "CHARMANDER",
            pokemonNumber: "#4",
            types: ["Fire"],
            imageUrl: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/4.png"
        )
        
        // Charizard 範例（有圖片）
        PokemonCard(
            pokemonId: 6,
            pokemonName: "CHARIZARD",
            pokemonNumber: "#6",
            types: ["Fire", "Flying"],
            imageUrl: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/6.png"
        )
    }
    .padding()
    .background(Color(.systemGray6))
}
