//
//  ButtonsView.swift
//  Nail2
//
//  Created by user29 on 2025/8/1.

//按鈕區域組件
import SwiftUI

struct ButtonsView: View {
    let onAddNail: () -> Void
    let onRemoveNail: () -> Void
    
    var body: some View {
        VStack(spacing: 10) {
            Button(action: onAddNail) {
                Text("我發脾氣了（+釘子）")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.pink)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }

            Button(action: onRemoveNail) {
                Text("我冷靜了（拔釘子）")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.gray.opacity(0.2))
                    .foregroundColor(.pink)
                    .cornerRadius(12)
            }
        }
        .padding(.horizontal)
    }
}
