//
//  AsyncImageView.swift
//  AhriPokemon
//
//  Created by Ahri on 2025/11/15.
//

import SwiftUI

// MARK: - Async Image View (SwiftUI 圖片載入器)
/// 用於 SwiftUI 的非同步圖片載入器
struct AsyncImageView: View {
    let url: String?
    let width: CGFloat
    let height: CGFloat
    
    var body: some View {
        if let urlString = url, let imageURL = URL(string: urlString) {
            AsyncImage(url: imageURL) { phase in
                switch phase {
                case .empty:
                    // 載入中
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemGray5))
                        
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .gray))
                    }
                    .frame(width: width, height: height)
                    
                case .success(let image):
                    // 成功載入
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: width, height: height)
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                    
                case .failure:
                    // 載入失敗
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemGray5))
                        
                        Image(systemName: "exclamationmark.triangle")
                            .font(.system(size: 24))
                            .foregroundColor(.gray)
                    }
                    .frame(width: width, height: height)
                    
                @unknown default:
                    // 未知狀態
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemGray5))
                        
                        Image(systemName: "questionmark")
                            .font(.system(size: 24))
                            .foregroundColor(.gray)
                    }
                    .frame(width: width, height: height)
                }
            }
        } else {
            // 沒有 URL
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemGray5))
                
                Image(systemName: "questionmark")
                    .font(.system(size: 24))
                    .foregroundColor(.gray)
            }
            .frame(width: width, height: height)
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        // 有效的圖片 URL
        AsyncImageView(
            url: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/1.png",
            width: 80,
            height: 80
        )
        
        // 無效的圖片 URL
        AsyncImageView(
            url: "invalid_url",
            width: 80,
            height: 80
        )
        
        // 沒有 URL
        AsyncImageView(
            url: nil,
            width: 80,
            height: 80
        )
    }
    .padding()
}

