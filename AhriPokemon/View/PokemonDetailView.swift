//
//  PokemonDetailView.swift
//  AhriPokemon
//
//  Created by Ahri on 2025/11/15.
//

import SwiftUI

struct PokemonDetailView: View {
    // 從外部傳入的 Pokemon 資料
    let pokemon: PokemonDisplayData
    
    // ViewModel
    @StateObject private var viewModel: PokemonDetailViewModel
    
    @Environment(\.dismiss) var dismiss
    
    // MARK: - Initializer
    init(pokemon: PokemonDisplayData) {
        self.pokemon = pokemon
        self._viewModel = StateObject(wrappedValue: PokemonDetailViewModel(pokemonId: pokemon.id))
    }
    
    
    var body: some View {
        let screenHeight = UIScreen.main.bounds.height
        let screenWidth = UIScreen.main.bounds.width
    
        ZStack {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 0) {
                    // 頂部導航欄
                    HStack {
                        // 返回按鈕
                        Button(action: {
                            dismiss()
                        }) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 24, weight: .semibold))
                                .foregroundColor(.black)
                                .frame(width: 36, height: 36)
                                .background(Color.white.opacity(0.6))
                                .clipShape(Circle())
                        }
                        
                        Spacer()
                        
                        // 寶可夢編號
                        Text("#\(String(format: "%03d", pokemon.id))")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        // 收藏按鈕
                        Button(action: {
                            viewModel.toggleFavorite()
                        }) {
                            Image(viewModel.isFavorite ? "redBall" : "greyBall")
                                .resizable()
                                .frame(width: 32, height: 30)
                        }
                        .frame(width: 36, height: 36)
                        .background(Color.white.opacity(0.6))
                        .clipShape(Circle())
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 50)
                    
                    // 寶可夢圖片與背景圓環
                    ZStack {
                        // 外圈 - 270度弧線
                        RotatingSemiCircle(
                            size: screenWidth / 1.4,
                            endAngle: .degrees(240),
                            colors: viewModel.gradientColors(for: pokemon.types).map { $0.opacity(0.7) },
                            lineWidth: 4,
                            duration: 3,
                            clockwise: true
                        )
                        
                        // 內圈 - 180度半圓
                        RotatingSemiCircle(
                            size: screenWidth / 1.7,
                            endAngle: .degrees(180),
                            colors: viewModel.gradientColors(for: pokemon.types).map { $0.opacity(0.5) },
                            lineWidth: 4.5,
                            duration: 4,
                            clockwise: false
                        )
                        
                        // 寶可夢圖片
                        AsyncImage(url: URL(string: pokemon.imageURL)) { image in
                            image
                                .resizable()
                                .scaledToFit()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: screenWidth / 1.6)
                    }
                    .frame(height: screenWidth / 1.4)
                    
                    // 底部白色區域
                    VStack(spacing: 0) {
                        // 寶可夢名稱
                        Text(pokemon.name)
                            .font(.system(size: 42, weight: .bold))
                            .foregroundColor(.black)
                            .padding(.top, 30)
                        
                        // 類型標籤
                        HStack(spacing: 12) {
                            ForEach(pokemon.types, id: \.self) { type in
                                Text(type)
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 24)
                                    .padding(.vertical, 8)
                                    .background(Color(AppColor.colorForType(type)))
                                    .cornerRadius(20)
                            }
                        }
                        .padding(.top, 16)
                        
                        // 體重和身高
                        HStack(spacing: 80) {
                            VStack(spacing: 8) {
                                Text(String(format: "%.1f KG", pokemon.weight))
                                    .font(.system(size: 22, weight: .bold))
                                    .foregroundColor(.black)
                                Text("Weight")
                                    .font(.system(size: 16))
                                    .foregroundColor(.gray)
                            }
                            
                            VStack(spacing: 8) {
                                Text(String(format: "%.1f M", pokemon.height))
                                    .font(.system(size: 22, weight: .bold))
                                    .foregroundColor(.black)
                                Text("Height")
                                    .font(.system(size: 16))
                                    .foregroundColor(.gray)
                            }
                        }
                        .padding(.top, 24)
                        
                        // Base Stats
                        VStack(alignment: .leading, spacing: 20) {
                            Text("Base Stats")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(.black)
                                .padding(.bottom, 8)
                            
                            // HP
                            StatRow(
                                label: "HP",
                                value: pokemon.hp,
                                maxValue: viewModel.maxStat,
                                color: Color(red: 0.93, green: 0.33, blue: 0.33)
                            )
                            
                            // ATK
                            StatRow(
                                label: "ATK",
                                value: pokemon.atk,
                                maxValue: viewModel.maxStat,
                                color: Color(red: 0.95, green: 0.60, blue: 0.20)
                            )
                            
                            // DEF
                            StatRow(
                                label: "DEF",
                                value: pokemon.def,
                                maxValue: viewModel.maxStat,
                                color: Color(red: 0.33, green: 0.60, blue: 0.93)
                            )
                            
                            // SPD
                            StatRow(
                                label: "SPD",
                                value: pokemon.spd,
                                maxValue: viewModel.maxStat,
                                color: Color(red: 0.40, green: 0.85, blue: 0.87)
                            )
                        }
                        .padding(.horizontal, 30)
                        .padding(.top, 32)
                        .padding(.bottom, 40)
                    }
                }
                .background(alignment: .top) {
                    Rectangle()
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: viewModel.gradientColors(for: pokemon.types)),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(height: screenHeight / 3)
                        .cornerRadius(60, corners: [.bottomLeft, .bottomRight])
                        .ignoresSafeArea(edges: .top)
                }
            }
            .ignoresSafeArea(edges: .top)
                
                
        }
        .navigationBarHidden(true)
    }
}



// 背景漸層圓角
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}


#Preview {
    PokemonDetailView(
        pokemon: PokemonDisplayData(
            id: 3,
            name: "VENUSAUR",
            types: ["Grass", "Poison"],
            imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/3.png",
            weight: 100.0,
            height: 2.0,
            hp: 80,
            atk: 82,
            def: 83,
            spd: 80
        )
    )
}
