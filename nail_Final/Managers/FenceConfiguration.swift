//
//  FenceConfiguration.swift
//  nail_Final
//
//  Created by user29 on 2025/8/1.

//籬笆配置管理
import SwiftUI

struct FenceConfiguration {
    // 籬笆尺寸
    static let fenceWidth: CGFloat = 350
    static let fenceHeight: CGFloat = 200
    
    // 格線配置
    static let nailsPerRow = 18
    static let nailsPerColumn = 9
    
    // 容量計算
//    static var normalFenceLimit: Int {
//        return nailsPerRow * nailsPerColumn  // 正常情況：162個
//    }
    
    static var testFenceLimit: Int {
        return 3  // 測試用：3個就滿
    }
    
    // 格線配置
    static var rows: [GridItem] {
        Array(repeating: GridItem(.flexible(), spacing: 8), count: nailsPerColumn)
    }
}
