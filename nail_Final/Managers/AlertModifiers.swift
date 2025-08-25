//
//  AlertModifiers.swift
//  nail_Final
//
//  Created by user29 on 2025/8/18.
//

import SwiftUI

struct AlertModifiers: ViewModifier {
    @ObservedObject var alertState: AlertState
    let onConfirmAddNail: () -> Void
    let onConfirmRemoveNail: () -> Void
    let onResetFence: () -> Void
    
    func body(content: Content) -> some View {
        content
            .alert("籬笆滿了", isPresented: $alertState.showFenceFullAlert) {
                Button("更換籬笆", action: onResetFence)
            } message: {
                Text("目前籬笆已滿，已記錄釘子與釘孔數據，現在開始新的一面籬笆。")
            }
            .alert("確定要釘釘子嗎？", isPresented: $alertState.showAddNailAlert) {
                Button("取消", role: .cancel) { }
                Button("確定釘釘子", action: onConfirmAddNail)
            } message: {
                Text("確定要因為發脾氣而釘一根釘子嗎？")
            }
            .alert("確定要拔釘子嗎？", isPresented: $alertState.showRemoveNailAlert) {
                Button("取消", role: .cancel) { }
                Button("確定拔釘子", action: onConfirmRemoveNail)
            } message: {
                Text("確定要因為冷靜下來而拔一根釘子嗎？")
            }
    }
}

extension View {
    func emotionalFenceAlerts(
        alertState: AlertState,
        onConfirmAddNail: @escaping () -> Void,
        onConfirmRemoveNail: @escaping () -> Void,
        onResetFence: @escaping () -> Void
    ) -> some View {
        modifier(AlertModifiers(
            alertState: alertState,
            onConfirmAddNail: onConfirmAddNail,
            onConfirmRemoveNail: onConfirmRemoveNail,
            onResetFence: onResetFence
        ))
    }
}
