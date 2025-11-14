//
//  NetworkManager.swift
//  AhriPokemon
//
//  Created by 鄒雨彤 on 2025/11/14.
//

import Foundation

// 自定義錯誤類型
enum NetworkError: Error {
    case badURL
    case requestFailed(Int) // 包含 HTTP 狀態碼
    case decodingError(Error) // 包含解碼錯誤的詳細資訊
    case unknown
}

class NetworkManager {
    
    static let shared = NetworkManager()
    private let decoder: JSONDecoder
    
    private init() {
        let decoder = JSONDecoder()
        
        // *** 關鍵優化 ***
        // 自動將 API 的 snake_case (例如 front_default)
        // 轉換為 Swift 的 camelCase (例如 frontDefault)
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        
        self.decoder = decoder
    }
    
    /**
     通用的非同步下載與解碼函式 (可重複使用)
     - Parameter urlString: 要抓取的 API URL 字串
     - Parameter type: 要解碼成的 Codable 型別 (例如 APIListResponse<APIListItem>.self)
     - Returns: 解碼後的物件
     */
    func fetch<T: Codable>(_ urlString: String, as type: T.Type) async throws -> T {
        guard let url = URL(string: urlString) else {
            throw NetworkError.badURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.unknown
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.requestFailed(httpResponse.statusCode)
        }
        
        do {
            let decodedData = try decoder.decode(T.self, from: data)
            return decodedData
        } catch {
            // 附上原始的解碼錯誤，方便 debug
            throw NetworkError.decodingError(error)
        }
    }
}
