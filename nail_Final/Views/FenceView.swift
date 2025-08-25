//
//  FenceView.swift
//  nail_Final
//
//  Created by user29 on 2025/8/1.

//籬笆 - 金屬色釘子版本
import SwiftUI

struct FenceView: View {
    let fence: [FenceNail]
    let rows: [GridItem]

    var body: some View {
        ZStack {
            // 籬笆背景
            FenceBackground()
                .frame(width: 350, height: 200)
            
            // 釘子和釘孔
            LazyHGrid(rows: rows, spacing: 10) {
                ForEach(fence) { item in
                    Circle()
                        .fill(item.isNail ? getNailColor(for: item) : .clear)
                        .overlay(
                            Circle()
                                .stroke(Color.gray.opacity(item.isNail ? 0 : 0.6), lineWidth: 1)
                        )
                        .frame(width: 8, height: 8)
                        .offset(x: item.offsetX, y: item.offsetY)
                        .scaleEffect(getNailScale(for: item))
                        .opacity(getNailOpacity(for: item))
                        .offset(y: getNailVerticalOffset(for: item))
                        .shadow(
                            color: item.isNail ? .black.opacity(0.3) : .clear,
                            radius: 2,
                            x: 1,
                            y: 1
                        )
                }
            }
            .padding(12)
        }
    }
    
    // 🎨 金屬色釘子顏色
    private func getNailColor(for item: FenceNail) -> Color {
        if item.isAnimating && item.animationPhase == 1 {
            // 動畫時更亮的金屬色
            return Color(red: 0.85, green: 0.82, blue: 0.75)
        } else {
            // 正常的金屬色 - 銀灰色帶點暖調
            return Color(red: 0.75, green: 0.72, blue: 0.68)
        }
    }
    
    private func getNailScale(for item: FenceNail) -> CGFloat {
        if item.isAnimating {
            switch item.animationPhase {
            case 1: return 1.8  // 第一次震動：最大
            case 2: return 1.4  // 第二次震動：中等
            case 3: return 1.0  // 第三次震動：正常大小
            case 4: return 1.0  // 拔釘子：保持正常大小
            default: return 1.0
            }
        }
        return 1.0
    }
    
    private func getNailOpacity(for item: FenceNail) -> Double {
        if item.isAnimating {
            switch item.animationPhase {
            case 2: return item.isNail ? 1.0 : 0.0
            case 4: return 0.0  // 拔釘子：透明化消失
            default: return item.isNail ? 1.0 : 1.0
            }
        }
        return item.isNail ? 1.0 : 1.0
    }
    
    private func getNailVerticalOffset(for item: FenceNail) -> CGFloat {
        if item.isAnimating {
            switch item.animationPhase {
            case 2: return item.isNail ? 0 : -10
            case 4: return -15  // 拔釘子：浮起來更高
            default: return 0
            }
        }
        return 0
    }
}

// MARK: - 籬笆背景組件（可選：簡潔版或木紋版）
struct FenceBackground: View {
    var body: some View {
        ZStack {
            // 木色背景
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(red: 0.8, green: 0.65, blue: 0.45))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color(red: 0.5, green: 0.4, blue: 0.3), lineWidth: 3)
                )
            
            // 垂直木條
            HStack(spacing: 40) {
                ForEach(0..<8, id: \.self) { _ in
                    Rectangle()
                        .fill(Color(red: 0.6, green: 0.5, blue: 0.35))
                        .frame(width: 3)
                        .opacity(0.6)
                }
            }
            
            // 水平木條
            VStack(spacing: 50) {
                ForEach(0..<3, id: \.self) { _ in
                    Rectangle()
                        .fill(Color(red: 0.6, green: 0.5, blue: 0.35))
                        .frame(height: 2)
                        .opacity(0.6)
                }
            }
            
            // 陰影效果
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.black.opacity(0.05),
                    Color.clear,
                    Color.black.opacity(0.05)
                ]),
                startPoint: .leading,
                endPoint: .trailing
            )
        }
    }
}

// MARK: - 金屬色釘子預覽
struct MetallicNailPreview: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("🔩 金屬色釘子效果")
                .font(.headline)
            
            HStack(spacing: 30) {
                VStack {
                    Circle()
                        .fill(Color(red: 0.75, green: 0.72, blue: 0.68))
                        .frame(width: 20, height: 20)
                        .shadow(color: .black.opacity(0.3), radius: 2, x: 1, y: 1)
                    Text("正常釘子")
                        .font(.caption)
                }
                
                VStack {
                    Circle()
                        .fill(Color(red: 0.85, green: 0.82, blue: 0.75))
                        .frame(width: 24, height: 24)
                        .shadow(color: .black.opacity(0.4), radius: 3, x: 1, y: 1)
                    Text("動畫時")
                        .font(.caption)
                }
                
                VStack {
                    Circle()
                        .stroke(Color.gray.opacity(0.6), lineWidth: 2)
                        .frame(width: 20, height: 20)
                    Text("釘孔")
                        .font(.caption)
                }
            }
        }
        .padding()
    }
}

#Preview("金屬釘子") {
    VStack {
        FenceView(fence: [
            FenceNail(isNail: true, offsetX: 0, offsetY: 0),
            FenceNail(isNail: false, offsetX: 1, offsetY: -1),
            FenceNail(isNail: true, offsetX: -0.5, offsetY: 0.5),
            FenceNail(isNail: true, offsetX: 2, offsetY: 1),
            FenceNail(isNail: false, offsetX: -1, offsetY: -0.5)
        ], rows: FenceConfiguration.rows)
        
        MetallicNailPreview()
    }
    .padding()
}
