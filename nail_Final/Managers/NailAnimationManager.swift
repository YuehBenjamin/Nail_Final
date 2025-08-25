//
//  NailAnimationManager.swift
//  nail_Final
//
//  Created by user29 on 2025/8/1.

//釘子動畫管理
import SwiftUI

struct NailAnimationManager {
    
    /// 執行釘釘子的三階段動畫和震動
    static func performNailAnimation(fence: Binding<[FenceNail]>, index: Int) {
        let impactFeedback = UIImpactFeedbackGenerator(style: .heavy)
        
        // 第一次震動 - 釘子最大 (1.8x)
        impactFeedback.impactOccurred()
        withAnimation(.easeInOut(duration: 0.15)) {
            fence.wrappedValue[index].animationPhase = 1
        }
        
        // 第二次震動 - 釘子中等 (1.4x)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            impactFeedback.impactOccurred()
            withAnimation(.easeInOut(duration: 0.15)) {
                if index < fence.wrappedValue.count {
                    fence.wrappedValue[index].animationPhase = 2
                }
            }
        }
        
        // 第三次震動 - 釘子正常 (1.0x)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            impactFeedback.impactOccurred()
            withAnimation(.easeInOut(duration: 0.15)) {
                if index < fence.wrappedValue.count {
                    fence.wrappedValue[index].animationPhase = 3
                }
            }
        }
        
        // 動畫結束，重置狀態
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            if index < fence.wrappedValue.count {
                fence.wrappedValue[index].isAnimating = false
                fence.wrappedValue[index].animationPhase = 0
            }
        }
    }
    
    /// 執行拔釘子的震動
    static func performRemoveNailFeedback() {
        let impactFeedback = UIImpactFeedbackGenerator(style: .medium)
        impactFeedback.impactOccurred()
    }
}
