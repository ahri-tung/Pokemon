//
//  AhriPokemonApp.swift
//  AhriPokemon
//
//  Created by 鄒雨彤 on 2025/11/14.
//

import SwiftUI
import UIKit

@main
struct AhriPokemonApp: App {
    var body: some Scene {
        WindowGroup {
            HomePageWrapper()
                .ignoresSafeArea()
        }
    }
}

// MARK: - SwiftUI Wrapper for UIKit HomePage
struct HomePageWrapper: UIViewControllerRepresentable {
    
    func makeUIViewController(context: Context) -> UINavigationController {
        let homeVC = HomePage()
        let navController = UINavigationController(rootViewController: homeVC)
        return navController
    }
    
    func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {
        // 不需要更新
    }
}
