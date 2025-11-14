//
//  PokemonListResponse.swift
//  AhriPokemon
//
//  Created by 鄒雨彤 on 2025/11/14.
//

import Foundation


// homePage list setion: /pokemon?limit=9&offset=0
struct PokemonListResponse: Codable {
    let results: [PokemonListItem]
}

//  homePage "results"
struct PokemonListItem: Codable, Identifiable {
    let name: String
    let url: String
    
    // count number"https://pokeapi.co/api/v2/pokemon/1/" -> 1
    var id: Int? {
        // from URL tack ID
        let parts = url.split(separator: "/")
        if let idString = parts.last {
            return Int(idString)
        }
        return nil
    }
}
