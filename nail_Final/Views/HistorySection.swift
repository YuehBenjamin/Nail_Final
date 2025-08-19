//
//  HistorySection.swift
//  Nail2
//
//  Created by user29 on 2025/8/1.

//歷史記錄區域組件
import SwiftUI

struct HistorySection: View {
    let logs: [EmotionLog]
    let onShowArchive: () -> Void
    
    var body: some View {
        VStack(spacing: 16) {
            Text("📋 歷史紀錄")
                .font(.headline)
                .padding(.horizontal)

            ScrollView {
                LogListView(logs: logs)
                    .padding(.horizontal)
            }
            .frame(height: 150)

            // 歷史紀錄入口按鈕
            Button(action: onShowArchive) {
                HStack {
                    Image(systemName: "archivebox")
                    Text("查看歷史籬笆")
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.gray.opacity(0.15))
                .cornerRadius(12)
                .padding(.horizontal)
            }
        }
    }
}
