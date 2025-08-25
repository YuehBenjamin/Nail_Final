//
//  FenceNail.swift
//  nail_Final
//
//  Created by user29 on 2025/8/1.

//釘子模型
import SwiftUI

struct FenceNail: Identifiable {
    let id: UUID
    var isNail: Bool
    let offsetX: CGFloat
    let offsetY: CGFloat
    var isAnimating: Bool = false
    var animationPhase: Int = 0 // 0: 正常, 1: 釘入動畫, 2: 拔出動畫
    
    // 修正：移除原本的 let id = UUID()，改用初始化器
    init(id: UUID = UUID(), isNail: Bool, offsetX: CGFloat, offsetY: CGFloat, isAnimating: Bool = false, animationPhase: Int = 0) {
        self.id = id
        self.isNail = isNail
        self.offsetX = offsetX
        self.offsetY = offsetY
        self.isAnimating = isAnimating
        self.animationPhase = animationPhase
    }
}
