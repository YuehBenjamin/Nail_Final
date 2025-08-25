//
//  ArchiveListView.swift
//  nail_Final
//
//  Created by user29 on 2025/8/1.

//歷史籬笆紀錄 - 沉穩風格版本
import SwiftUI

struct ArchiveListView: View {
    let archivedLogs: [ArchivedFenceRecord]

    var body: some View {
        NavigationStack {
            ZStack {
                // 背景色
                AppColors.softBackground
                    .ignoresSafeArea()
                
                if archivedLogs.isEmpty {
                    // 空狀態
                    VStack(spacing: 20) {
                        Text("📦")
                            .font(.system(size: 60))
                            .opacity(0.3)
                        
                        Text("還沒有歷史籬笆")
                            .font(.system(size: 18, weight: .medium, design: .rounded))
                            .foregroundColor(AppColors.lightGraphite)
                        
                        Text("當籬笆滿了後，會自動保存到這裡")
                            .font(.system(size: 14, weight: .regular, design: .rounded))
                            .foregroundColor(AppColors.lightGraphite.opacity(0.7))
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                } else {
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(archivedLogs.reversed()) { record in
                                NavigationLink(destination: ArchiveDetailView(record: record)) {
                                    ArchiveCard(record: record)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("歷史籬笆")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

// MARK: - 歷史籬笆卡片組件
struct ArchiveCard: View {
    let record: ArchivedFenceRecord
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // 頂部時間和箭頭
            HStack {
                HStack(spacing: 8) {
                    Circle()
                        .fill(AppColors.woodenBrown.opacity(0.6))
                        .frame(width: 8, height: 8)
                    
                    Text("\(record.timestamp.formatted(.dateTime.month().day().hour().minute()))")
                        .font(.system(size: 16, weight: .medium, design: .rounded))
                        .foregroundColor(AppColors.woodenBrown)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(AppColors.lightGraphite)
            }
            
            // 統計資訊
            HStack(spacing: 20) {
                // 釘子數量
                HStack(spacing: 6) {
                    Circle()
                        .fill(AppColors.mutedRed.opacity(0.7))
                        .frame(width: 10, height: 10)
                    Text("釘子 \(record.nailCount)")
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .foregroundColor(AppColors.darkGraphite)
                }
                
                // 釘孔數量
                HStack(spacing: 6) {
                    Circle()
                        .stroke(AppColors.mutedBlue.opacity(0.7), lineWidth: 2)
                        .frame(width: 10, height: 10)
                    Text("釘孔 \(record.holeCount)")
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .foregroundColor(AppColors.darkGraphite)
                }
                
                Spacer()
                
                // 記錄數量
                Text("\(record.emotionLogs.count) 筆記錄")
                    .font(.system(size: 12, weight: .regular, design: .rounded))
                    .foregroundColor(AppColors.lightGraphite)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(AppColors.lightGraphite.opacity(0.1))
                    .cornerRadius(8)
            }
        }
        .padding(16)
        .background(AppColors.cardBackground)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(AppColors.lightGraphite.opacity(0.2), lineWidth: 1)
        )
        .shadow(color: AppColors.darkGraphite.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}

#Preview("歷史籬笆列表 - 有資料") {
    ArchiveListView(archivedLogs: [
        ArchivedFenceRecord(
            timestamp: Date(),
            nailCount: 5,
            holeCount: 3,
            emotionLogs: [
                EmotionLog(date: Date().addingTimeInterval(-3600), action: "釘子"),
                EmotionLog(date: Date().addingTimeInterval(-1800), action: "拔釘子"),
                EmotionLog(date: Date().addingTimeInterval(-900), action: "釘子")
            ]
        ),
        ArchivedFenceRecord(
            timestamp: Date().addingTimeInterval(-86400),
            nailCount: 8,
            holeCount: 6,
            emotionLogs: [
                EmotionLog(date: Date().addingTimeInterval(-90000), action: "釘子"),
                EmotionLog(date: Date().addingTimeInterval(-89000), action: "釘子")
            ]
        )
    ])
}

#Preview("歷史籬笆列表 - 空狀態") {
    ArchiveListView(archivedLogs: [])
}
