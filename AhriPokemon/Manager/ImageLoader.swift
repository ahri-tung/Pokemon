//
//  ImageLoader.swift
//  AhriPokemon
//
//  Created by Ahri on 2025/11/14.
//

import UIKit

// MARK: - Image Loader (圖片載入管理)
class ImageLoader {
    
    // MARK: - Singleton
    static let shared = ImageLoader()
    
    private init() {}
    
    // 圖片快取
    private let cache = NSCache<NSString, UIImage>()
    
    // MARK: - Public Methods
    
    /**
     載入圖片並設定到 UIImageView
     - Parameter urlString: 圖片 URL 字串
     - Parameter imageView: 要設定圖片的 UIImageView
     */
    func loadImage(from urlString: String, into imageView: UIImageView) {
        // 先清空圖片
        imageView.image = nil
        
        // 檢查快取
        let cacheKey = NSString(string: urlString)
        if let cachedImage = cache.object(forKey: cacheKey) {
            imageView.image = cachedImage
            return
        }
        
        // 從網路載入
        guard let url = URL(string: urlString) else {
            print("❌ 無效的圖片 URL: \(urlString)")
            return
        }
        
        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                if let image = UIImage(data: data) {
                    // 儲存到快取
                    self.cache.setObject(image, forKey: cacheKey)
                    
                    // 更新 UI
                    await MainActor.run {
                        imageView.image = image
                    }
                }
            } catch {
                print("❌ 圖片載入失敗: \(error.localizedDescription)")
            }
        }
    }
    
    /**
     清除圖片快取
     */
    func clearCache() {
        cache.removeAllObjects()
    }
}

