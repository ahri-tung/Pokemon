//
//  AllPokemon.swift
//  AhriPokemon
//
//  Created by Ahri on 2025/11/15.
//

import SwiftUI

struct AllPokemon: View {
    @Environment(\.presentationMode) var presentationMode
    
    // MARK: - State
    @State private var displayedPokemons: [(name: String, number: String, types: [String], isFavorite: Bool)] = []
    @State private var isLoading = false
    @State private var currentPage = 0
    private let itemsPerPage = 20
    
    // MARK: - Mock Data Source (模擬完整資料庫)
    private let allMockPokemons: [(name: String, number: String, types: [String], isFavorite: Bool)] = [
        ("Bulbasaur", "#1", ["Grass", "Poison"], false),
        ("Ivysaur", "#2", ["Grass", "Poison"], true),
        ("Venusaur", "#3", ["Grass", "Poison"], false),
        ("Charmander", "#4", ["Fire"], true),
        ("Charmeleon", "#5", ["Fire"], false),
        ("Charizard", "#6", ["Fire", "Flying"], false),
        ("Squirtle", "#7", ["Water"], false),
        ("Wartortle", "#8", ["Water"], true),
        ("Blastoise", "#9", ["Water"], false),
        ("Caterpie", "#10", ["Bug"], false),
        ("Metapod", "#11", ["Bug"], false),
        ("Butterfree", "#12", ["Bug", "Flying"], true),
        ("Weedle", "#13", ["Bug", "Poison"], false),
        ("Kakuna", "#14", ["Bug", "Poison"], false),
        ("Beedrill", "#15", ["Bug", "Poison"], false),
        ("Pidgey", "#16", ["Normal", "Flying"], false),
        ("Pidgeotto", "#17", ["Normal", "Flying"], true),
        ("Pidgeot", "#18", ["Normal", "Flying"], false),
        ("Rattata", "#19", ["Normal"], false),
        ("Raticate", "#20", ["Normal"], false),
        ("Spearow", "#21", ["Normal", "Flying"], false),
        ("Fearow", "#22", ["Normal", "Flying"], false),
        ("Ekans", "#23", ["Poison"], true),
        ("Arbok", "#24", ["Poison"], false),
        ("Pikachu", "#25", ["Electric"], true),
        ("Raichu", "#26", ["Electric"], false),
        ("Sandshrew", "#27", ["Ground"], false),
        ("Sandslash", "#28", ["Ground"], false),
        ("Nidoran♀", "#29", ["Poison"], false),
        ("Nidorina", "#30", ["Poison"], false),
        ("Nidoqueen", "#31", ["Poison", "Ground"], false),
        ("Nidoran♂", "#32", ["Poison"], true),
        ("Nidorino", "#33", ["Poison"], false),
        ("Nidoking", "#34", ["Poison", "Ground"], false),
        ("Clefairy", "#35", ["Fairy"], true),
        ("Clefable", "#36", ["Fairy"], false),
        ("Vulpix", "#37", ["Fire"], false),
        ("Ninetales", "#38", ["Fire"], true),
        ("Jigglypuff", "#39", ["Normal", "Fairy"], false),
        ("Wigglytuff", "#40", ["Normal", "Fairy"], false),
        ("Zubat", "#41", ["Poison", "Flying"], false),
        ("Golbat", "#42", ["Poison", "Flying"], false),
        ("Oddish", "#43", ["Grass", "Poison"], true),
        ("Gloom", "#44", ["Grass", "Poison"], false),
        ("Vileplume", "#45", ["Grass", "Poison"], false),
        ("Paras", "#46", ["Bug", "Grass"], false),
        ("Parasect", "#47", ["Bug", "Grass"], false),
        ("Venonat", "#48", ["Bug", "Poison"], false),
        ("Venomoth", "#49", ["Bug", "Poison"], true),
        ("Diglett", "#50", ["Ground"], false),
        ("Dugtrio", "#51", ["Ground"], false),
        ("Meowth", "#52", ["Normal"], true),
        ("Persian", "#53", ["Normal"], false),
        ("Psyduck", "#54", ["Water"], false),
        ("Golduck", "#55", ["Water"], false),
        ("Mankey", "#56", ["Fighting"], false),
        ("Primeape", "#57", ["Fighting"], true),
        ("Growlithe", "#58", ["Fire"], false),
        ("Arcanine", "#59", ["Fire"], false),
        ("Poliwag", "#60", ["Water"], false)
    ]
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(displayedPokemons.indices, id: \.self) { index in
                    let pokemon = displayedPokemons[index]
                    PokemonCard(
                        pokemonName: pokemon.name,
                        pokemonNumber: pokemon.number,
                        types: pokemon.types,
                        imageUrl: nil,
                        isFavorite: pokemon.isFavorite
                    )
                    .padding(.horizontal, 16)
                    .onAppear {
                        // 當滾動到倒數第 5 個項目時，開始載入下一頁
                        if index == displayedPokemons.count - 5 {
                            loadMorePokemonsIfNeeded()
                        }
                    }
                }
                
                // 載入指示器
                if isLoading {
                    HStack {
                        Spacer()
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle())
                            .scaleEffect(1.2)
                            .padding(.vertical, 20)
                        Spacer()
                    }
                }
            }
            .padding(.top, 16)
            .padding(.bottom, 16)
        }
        .background(Color(.systemGray6))
        .navigationTitle("All Pokémon")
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
        .onAppear {
            // 首次載入
            if displayedPokemons.isEmpty {
                loadMorePokemons()
            }
        }
    }
    
    // MARK: - Pagination Methods
    
    /// 載入更多寶可夢資料
    private func loadMorePokemons() {
        guard !isLoading else { return }
        
        isLoading = true
        
        // 模擬 API 延遲
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            let startIndex = currentPage * itemsPerPage
            let endIndex = min(startIndex + itemsPerPage, allMockPokemons.count)
            
            // 檢查是否還有更多資料
            if startIndex < allMockPokemons.count {
                let newPokemons = Array(allMockPokemons[startIndex..<endIndex])
                displayedPokemons.append(contentsOf: newPokemons)
                currentPage += 1
            }
            
            isLoading = false
        }
    }
    
    /// 檢查是否需要載入更多資料
    private func loadMorePokemonsIfNeeded() {
        // 檢查是否已經載入所有資料
        let hasMoreData = displayedPokemons.count < allMockPokemons.count
        
        if hasMoreData && !isLoading {
            loadMorePokemons()
        }
    }
}

#Preview {
    AllPokemon()
}
