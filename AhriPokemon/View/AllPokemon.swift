//
//  AllPokemon.swift
//  AhriPokemon
//
//  Created by Ahri on 2025/11/15.
//

import SwiftUI

struct AllPokemon: View {
    @Environment(\.presentationMode) var presentationMode
    
    // MARK: - Mock Data
    private let mockPokemons: [(name: String, number: String, types: [String], isFavorite: Bool)] = [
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
        ("Nidorina", "#30", ["Poison"], false)
    ]
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(mockPokemons.indices, id: \.self) { index in
                    let pokemon = mockPokemons[index]
                    PokemonCard(
                        pokemonName: pokemon.name,
                        pokemonNumber: pokemon.number,
                        types: pokemon.types,
                        imageUrl: nil,
                        isFavorite: pokemon.isFavorite
                    )
                    .padding(.horizontal, 16)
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
    }
}

#Preview {
    AllPokemon()
}
