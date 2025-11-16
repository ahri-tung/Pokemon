//
//  SplashScreenView.swift
//  AhriPokemon
//
//  Created by Cursor AI
//

import SwiftUI

struct  LaunchScreen: View {
    @State private var isActive = false
    @State private var size = 0.8
    @State private var opacity = 0.5
    
    var body: some View {
        if isActive {
            HomePageWrapper()
                .ignoresSafeArea()
        } else {
            ZStack {
                Color.white
                    .ignoresSafeArea()
                
                VStack(alignment: .center, spacing: 0) {
                    Image("pokemon_pikachu")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200, height: 200)
                        .scaleEffect(size)
                        .opacity(opacity)
                        .onAppear {
                            withAnimation(.easeIn(duration: 1.2)) {
                                self.size = 1.0
                                self.opacity = 1.0
                            }
                        }
                    
                    Text("Pokémon")
                        .font(.system(size: 40, weight: .bold))
                        .foregroundColor(.yellow)
                        .shadow(color: .black, radius: 0, x: -2, y: 2)
                        .shadow(color: .black, radius: 0, x: 2, y: 2)
                        .padding(.top, 20)
                        .opacity(opacity)
                }
            }
            .onAppear {
                // 2.5 秒後進入主畫面
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                    withAnimation {
                        self.isActive = true
                    }
                }
            }
        }
    }
}

#Preview {
    LaunchScreen()
}

