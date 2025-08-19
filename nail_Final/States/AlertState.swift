//
//  AlertState.swift    警告狀態管理
//  Nail2
//
//  Created by user29 on 2025/8/18.
//

import Foundation

@MainActor
class AlertState: ObservableObject {
    @Published var showFenceFullAlert = false
    @Published var showAddNailAlert = false
    @Published var showRemoveNailAlert = false
    
    func showAddNailConfirmation() {
        showAddNailAlert = true
    }
    
    func showRemoveNailConfirmation() {
        showRemoveNailAlert = true
    }
    
    func showFenceFullWarning() {
        showFenceFullAlert = true
    }
    
    func dismissAll() {
        showFenceFullAlert = false
        showAddNailAlert = false
        showRemoveNailAlert = false
    }
}
