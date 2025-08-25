//
//  NavigationState.swift   導航狀態管理
//  nail_Final
//
//  Created by user29 on 2025/8/18.
//

import Foundation

@MainActor
class NavigationState: ObservableObject {
    @Published var showArchiveView = false
    
    func showArchive() {
        showArchiveView = true
    }
    
    func hideArchive() {
        showArchiveView = false
    }
}
