//
//  PokemonDetailView.swift
//  AhriPokemon
//
//  Created by Ahri on 2025/11/15.
//

import SwiftUI

struct PokemonDetailView: View {
    // 假資料
    let pokemonId = "003"
    let pokemonName = "Venusaur"
    let types = ["Grass", "Poison"]
    let weight = "100.0"
    let height = "2.0"
    let imageUrl = "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/3.png"
    
    // 能力值
    let hp = 80
    let atk = 82
    let def = 83
    let spd = 80
    let maxStat = 255
    
    @Environment(\.dismiss) var dismiss
    @State private var isFavorite = false
    
    
    var body: some View {
        let screenHeight = UIScreen.main.bounds.height
        
        ZStack {

            Rectangle()
                .fill(LinearGradient(
                    gradient: Gradient(colors: [
                        Color(AppColor.grassType),
                        Color(AppColor.poisonType)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
                .frame(height: screenHeight / 3) // 想要的比例
                .cornerRadius(60, corners: [.bottomLeft, .bottomRight])

            
   
//            VStack(spacing: 0) {
//                // 頂部導航欄
//                HStack {
//                    // 返回按鈕
//                    Button(action: {
//                        dismiss()
//                    }) {
//                        Image(systemName: "chevron.left")
//                            .font(.system(size: 24, weight: .semibold))
//                            .foregroundColor(.black)
//                            .frame(width: 50, height: 50)
//                            .background(Color.white.opacity(0.6))
//                            .clipShape(Circle())
//                    }
//                    
//                    Spacer()
//                    
//                    // 寶可夢編號
//                    Text("#\(pokemonId)")
//                        .font(.system(size: 16, weight: .bold))
//                        .foregroundColor(.white)
//                    
//                    Spacer()
//                    
//                    // 收藏按鈕
//                    Button(action: {
//                        isFavorite.toggle()
//                    }) {
//                        Image(isFavorite ? "redBall" : "greyBall")
//                            .resizable()
//                            .frame(width: 30, height: 30)
//                    }
//                    .frame(width: 50, height: 50)
//                    .background(Color.white.opacity(0.6))
//                    .clipShape(Circle())
//                }
//                .padding(.horizontal, 20)
//
//                
//
//                // 寶可夢圖片
//                AsyncImage(url: URL(string: imageUrl)) { image in
//                    image
//                        .resizable()
//                        .aspectRatio(contentMode: .fit)
//                } placeholder: {
//                    ProgressView()
//                }
//                .frame(width: 150, height: 150)
//                .padding(.top, 20)
//                
//                // 底部白色區域
//                VStack(spacing: 0) {
//                    // 寶可夢名稱
//                    Text(pokemonName)
//                        .font(.system(size: 42, weight: .bold))
//                        .foregroundColor(.black)
//                        .padding(.top, 30)
//                    
//                    // 類型標籤
//                    HStack(spacing: 12) {
//                        ForEach(types, id: \.self) { type in
//                            Text(type)
//                                .font(.system(size: 18, weight: .semibold))
//                                .foregroundColor(.white)
//                                .padding(.horizontal, 24)
//                                .padding(.vertical, 8)
//                                .background(Color(AppColor.colorForType(type)))
//                                .cornerRadius(20)
//                        }
//                    }
//                    .padding(.top, 16)
//                    
//                    // 體重和身高
//                    HStack(spacing: 80) {
//                        VStack(spacing: 8) {
//                            Text("\(weight) KG")
//                                .font(.system(size: 24, weight: .bold))
//                                .foregroundColor(.black)
//                            Text("Weight")
//                                .font(.system(size: 16))
//                                .foregroundColor(.gray)
//                        }
//                        
//                        VStack(spacing: 8) {
//                            Text("\(height) M")
//                                .font(.system(size: 24, weight: .bold))
//                                .foregroundColor(.black)
//                            Text("Height")
//                                .font(.system(size: 16))
//                                .foregroundColor(.gray)
//                        }
//                    }
//                    .padding(.top, 24)
//                    
//                    // Base Stats
//                    VStack(alignment: .leading, spacing: 20) {
//                        Text("Base Stats")
//                            .font(.system(size: 24, weight: .bold))
//                            .foregroundColor(.black)
//                            .padding(.bottom, 8)
//                        
//                        // HP
//                        StatRow(
//                            label: "HP",
//                            value: hp,
//                            maxValue: maxStat,
//                            color: Color(red: 0.93, green: 0.33, blue: 0.33)
//                        )
//                        
//                        // ATK
//                        StatRow(
//                            label: "ATK",
//                            value: atk,
//                            maxValue: maxStat,
//                            color: Color(red: 0.95, green: 0.60, blue: 0.20)
//                        )
//                        
//                        // DEF
//                        StatRow(
//                            label: "DEF",
//                            value: def,
//                            maxValue: maxStat,
//                            color: Color(red: 0.33, green: 0.60, blue: 0.93)
//                        )
//                        
//                        // SPD
//                        StatRow(
//                            label: "SPD",
//                            value: spd,
//                            maxValue: maxStat,
//                            color: Color(red: 0.40, green: 0.85, blue: 0.87)
//                        )
//                    }
//                    .padding(.horizontal, 24)
//                    .padding(.top, 32)
//
//                    Spacer()
//                }
//                .frame(maxWidth: .infinity)
//                .background(Color.white)
//            }
                
                
        }.frame(maxHeight: .infinity, alignment: .top)
        .navigationBarHidden(true)
        .edgesIgnoringSafeArea(.all)

    }
}

// 能力值行組件
struct StatRow: View {
    let label: String
    let value: Int
    let maxValue: Int
    let color: Color
    
    var body: some View {
        HStack(spacing: 16) {
            Text(label)
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(.gray)
                .frame(width: 50, alignment: .leading)
            
            ZStack(alignment: .leading) {
                // 背景條
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.gray.opacity(0.2))
                    .frame(height: 24)
                
                // 進度條
                RoundedRectangle(cornerRadius: 10)
                    .fill(color)
                    .frame(width: CGFloat(value) / CGFloat(maxValue) * 180, height: 24)
            }
            .frame(width: 180)
            
            Text("\(value)/\(maxValue)")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.black)
        }
    }
}

// 自定義圓角擴展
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
    PokemonDetailView()
}
