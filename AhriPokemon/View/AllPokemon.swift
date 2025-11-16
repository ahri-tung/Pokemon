//
//  AllPokemon.swift
//  AhriPokemon
//
//  Created by Ahri on 2025/11/15.
//

import SwiftUI

struct AllPokemon: View {
    @Environment(\.presentationMode) var presentationMode
    
    // MARK: - ViewModel
    @StateObject private var viewModel = AllPokemonViewModel()
    
    var body: some View {
        ZStack {
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(viewModel.displayedPokemons.indices, id: \.self) { index in
                        let pokemon = viewModel.displayedPokemons[index]
                        NavigationLink(destination: PokemonDetailView(pokemon: pokemon)) {
                            PokemonCard(
                                pokemonId: pokemon.id,
                                pokemonName: pokemon.name,
                                pokemonNumber: "#\(pokemon.id)",
                                types: pokemon.types,
                                imageUrl: pokemon.imageURL
                            )
                        }
                        .buttonStyle(PlainButtonStyle())
                        .padding(.horizontal, 16)
                        .onAppear {
                            // 當滾動到倒數第 5 個項目時，開始載入下一頁
                            viewModel.loadMorePokemonsIfNeeded(currentIndex: index)
                        }
                    }
                    
                    // 載入指示器
                    if viewModel.isLoading && viewModel.hasMorePokemons {
                        HStack {
                            Spacer()
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle())
                                .scaleEffect(1.2)
                                .padding(.vertical, 20)
                            Spacer()
                        }
                    }
                    
                    // 錯誤訊息
                    if let errorMessage = viewModel.errorMessage {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .padding()
                    }
                }
                .padding(.top, 16)
                .padding(.bottom, 16)
            }
            
            // 初次載入的 Loading 狀態
            if viewModel.displayedPokemons.isEmpty && viewModel.isLoading {
                VStack {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle())
                        .scaleEffect(1.5)
                    Text("Loading Pokémon...")
                        .foregroundColor(.gray)
                        .padding(.top, 16)
                }
            }
        }
        .background(Color(.systemGray6))
        .navigationTitle("All Pokémon")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(false)  // 明確設置導航欄為顯示狀態，覆蓋 PokemonDetailView 的隱藏設置
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: {
                    presentationMode.wrappedValue.dismiss()
                }) {
                    ZStack {
                        Circle()
                            .fill(Color.white)
                            .frame(width: 36, height: 36)  // 改小尺寸避免被裁切
                            .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 1)
                        
                        Image(systemName: "chevron.left")
                            .foregroundColor(.black)
                            .font(.system(size: 18, weight: .semibold))  // 相應調整圖標大小
                    }
                }
                .frame(height: 44)  // 給按鈕區域更多高度空間
            }
        }
        .task {
            await viewModel.loadInitialPokemons()
        }
    }
}

#Preview {
    AllPokemon()
}
