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
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(viewModel.displayedPokemons.indices, id: \.self) { index in
                    let pokemon = viewModel.displayedPokemons[index]
                    NavigationLink(destination: PokemonDetailView(
                        pokemonId: pokemon.id,
                        pokemonName: pokemon.name,
                        types: pokemon.types,
                        imageUrl: pokemon.imageURL
                    )) {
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
        .background(Color(.systemGray6))
        .navigationTitle("All Pokémon")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: {
                    presentationMode.wrappedValue.dismiss()
                }) {
                    ZStack {
                        Circle()
                            .fill(Color.white)
                            .frame(width: 45, height: 45)
                        
                        Image(systemName: "chevron.left")
                            .foregroundColor(.black)
                            .font(.system(size: 20, weight: .semibold))
                    }
                }
            }
        }
        .task {
            // 首次載入（使用 .task 而非 .onAppear 因為是 async）
            await viewModel.loadInitialPokemons()
        }
    }
}

#Preview {
    AllPokemon()
}
