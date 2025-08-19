//
//  StatusView.swift    狀態顯示組件
//  Nail2
//
//  Created by user29 on 2025/8/18.
//

import SwiftUI

struct StatusView: View {
    let nailCount: Int
    let holeCount: Int
    
    var body: some View {
        Text("釘子：\(nailCount)，釘孔：\(holeCount)")
            .font(.caption)
    }
}
