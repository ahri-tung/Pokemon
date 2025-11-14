//
//  PokemonViewModel.swift
//  AhriPokemon
//
//  Created by 鄒雨彤 on 2025/11/14.
//
//
//import Foundation
//
//// 為了在 View 中顯示而組合的資料結構
//// 它符合 Identifiable，這樣 List 才能辨識它
//struct PokemonDisplayData: Identifiable {
//    let id: Int
//    let name: String
//    let types: [String]
//    let imageURL: URL?
//}
//
//// 標記 @MainActor 可以確保所有
//// @Published 屬性的變更都在主執行緒上
//@MainActor
//class PokemonViewModel: ObservableObject {
//    
//    // @Published 會在資料變更時「自動通知」SwiftUI View 更新
//    @Published var pokemons: [PokemonDisplayData] = []
//    @Published var isLoading = false
//    @Published var errorMessage: String?
//    
//    private let networkManager = NetworkManager.shared
//    
//    // ViewModel 的核心邏S輯函式
//    func fetchFirstNinePokemon() async {
//        isLoading = true
//        errorMessage = nil
//        
//        do {
//            // 1. 取得列表 (使用可重複的 NetworkManager)
//            let listURL = ApiEndpoints.getPokemonList(limit: 9)
//            let listResponse = try await networkManager.fetch(listURL, as: PokemonListResponse.self)
//            
//            // 暫時存放的陣列
//            var loadedPokemons: [PokemonDisplayData] = []
//            
//            // 2. 遍歷列表，取得每一筆的詳細資料
//            for item in listResponse.results {
//                guard let id = item.id else { continue }
//                
//                let detailURL = ApiEndpoints.getPokemonDetail(id: id)
//                
//                // 再次使用可重複的 NetworkManager
//                let detail = try await networkManager.fetch(detailURL, as: PokemonDetail.self)
//                
//                // 3. 組合 View 需要的資料
//                let displayData = PokemonDisplayData(
//                    id: detail.id,
//                    name: detail.name.capitalized, // 首字母大寫
//                    types: detail.types.map { $0.type.name },
//                    imageURL: URL(string: detail.sprites.other.officialArtwork.frontDefault)
//                )
//                loadedPokemons.append(displayData)
//            }
//            
//            // 4. 一次性更新 @Published 屬性，觸發 UI 刷新
//            self.pokemons = loadedPokemons
//            
//        } catch {
//            // 處理所有可能的錯誤
//            self.errorMessage = "資料載入失敗: \(error.localizedDescription)"
//        }
//        
//        isLoading = false
//    }
//}
