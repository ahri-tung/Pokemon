//
//  RotatingSemiCircle.swift
//  AhriPokemon
//
//  Created by Cursor AI
//

import SwiftUI

// MARK: - SemiCircle Shape
/// 半圓形狀組件
/// 可自定義起始角度和結束角度來繪製圓弧
struct SemiCircle: Shape {
    var startAngle: Angle = .degrees(0)
    var endAngle: Angle = .degrees(180)
    var clockwise: Bool = false
    
    /// 初始化半圓
    /// - Parameters:
    ///   - startAngle: 起始角度，預設為 0 度
    ///   - endAngle: 結束角度，預設為 180 度（半圓）
    ///   - clockwise: 是否順時針繪製，預設為逆時針（false）
    init(startAngle: Angle = .degrees(0), endAngle: Angle = .degrees(180), clockwise: Bool = false) {
        self.startAngle = startAngle
        self.endAngle = endAngle
        self.clockwise = clockwise
    }
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let radius = min(rect.width, rect.height) / 2
        
        // 繪製圓弧
        path.addArc(
            center: center,
            radius: radius,
            startAngle: startAngle,
            endAngle: endAngle,
            clockwise: clockwise
        )
        
        return path
    }
}

// MARK: - RotatingSemiCircle View
/// 旋轉的半圓環組件
/// 可自定義大小、角度、顏色和旋轉速度
struct RotatingSemiCircle: View {
    let size: CGFloat
    let endAngle: Angle
    let colors: [Color]
    let lineWidth: CGFloat
    let duration: Double
    let clockwise: Bool
    
    @State private var rotation: Double = 0
    
    /// 初始化旋轉半圓環
    /// - Parameters:
    ///   - size: 圓環的寬高
    ///   - endAngle: 弧線的結束角度（預設 180 度為半圓）
    ///   - colors: 漸變顏色陣列
    ///   - lineWidth: 線條寬度
    ///   - duration: 旋轉一圈的時長（秒）
    ///   - clockwise: 是否順時針旋轉（預設順時針）
    init(
        size: CGFloat,
        endAngle: Angle = .degrees(180),
        colors: [Color],
        lineWidth: CGFloat = 3,
        duration: Double = 5,
        clockwise: Bool = true
    ) {
        self.size = size
        self.endAngle = endAngle
        self.colors = colors
        self.lineWidth = lineWidth
        self.duration = duration
        self.clockwise = clockwise
    }
    
    var body: some View {
        SemiCircle(endAngle: endAngle)
            .stroke(
                LinearGradient(
                    colors: colors,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ),
                lineWidth: lineWidth
            )
            .frame(width: size, height: size)
            .rotationEffect(.degrees(rotation))
            .onAppear {
                withAnimation(.linear(duration: duration).repeatForever(autoreverses: false)) {
                    rotation = clockwise ? 360 : -360
                }
            }
    }
}

// MARK: - Preview
#Preview {
    ZStack {
        Color.gray.opacity(0.2)
            .ignoresSafeArea()
        
        ZStack {
            // 外圈 - 紫色
            RotatingSemiCircle(
                size: 300,
                endAngle: .degrees(270),
                colors: [Color.purple.opacity(0.7), Color.purple.opacity(0.4)],
                lineWidth: 4,
                duration: 6,
                clockwise: true
            )
            
            // 內圈 - 藍色
            RotatingSemiCircle(
                size: 200,
                endAngle: .degrees(180),
                colors: [Color.blue.opacity(0.6), Color.cyan.opacity(0.4)],
                lineWidth: 3,
                duration: 4,
                clockwise: false
            )
            
            // 中心圖片
            Image(systemName: "star.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                .foregroundColor(.yellow)
        }
    }
}

