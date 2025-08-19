//
//  FenceView.swift
//  Nail2
//
//  Created by user29 on 2025/8/1.

//籬笆
import SwiftUI

struct FenceView: View {
    let fence: [FenceNail]
    let rows: [GridItem]  // 改成 rows

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.gray.opacity(0.2))
                .frame(width: 350, height: 200)

            LazyHGrid(rows: rows, spacing: 10) {  // 改回 LazyHGrid，水平排列
                ForEach(fence) { item in
                    Circle()
                        .fill(item.isNail ? Color.black : .clear)
                        .overlay(
                            Circle()
                                .stroke(Color.gray.opacity(item.isNail ? 0 : 1), lineWidth: 1)
                        )
                        .frame(width: 8, height: 8)
                        .offset(x: item.offsetX, y: item.offsetY)
                        .scaleEffect(getNailScale(for: item))
                        .opacity(getNailOpacity(for: item))
                        .offset(y: getNailVerticalOffset(for: item))
                }
            }
            .padding(12)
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
