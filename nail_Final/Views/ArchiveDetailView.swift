//
//  ArchiveDetailView.swift
//  nail_Final
//
//  Created by user29 on 2025/8/1.

//歷史籬笆詳細頁面 - 沉穩風格版本
import SwiftUI

struct ArchiveDetailView: View {
    let record: ArchivedFenceRecord
    
    var body: some View {
        ZStack {
            // 背景色
            AppColors.softBackground
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    // 籬笆資訊卡片
                    VStack(spacing: 16) {
                        // 時間標題
                        HStack {
                            Rectangle()
                                .fill(AppColors.woodenBrown)
                                .frame(width: 4, height: 20)
                            
                            Text("\(record.timestamp.formatted(.dateTime.month().day().hour().minute()))")
                                .font(.system(size: 20, weight: .semibold, design: .rounded))
                                .foregroundColor(AppColors.woodenBrown)
                            
                            Spacer()
                        }
                        
                        // 統計數據
                        HStack(spacing: 40) {
                            VStack(spacing: 8) {
                                Circle()
                                    .fill(AppColors.mutedRed.opacity(0.7))
                                    .frame(width: 40, height: 40)
                                    .overlay(
                                        Text("🔨")
                                            .font(.system(size: 20))
                                    )
                                
                                Text("\(record.nailCount)")
                                    .font(.system(size: 24, weight: .bold, design: .rounded))
                                    .foregroundColor(AppColors.mutedRed)
                                
                                Text("釘子")
                                    .font(.system(size: 12, weight: .medium, design: .rounded))
                                    .foregroundColor(AppColors.lightGraphite)
                            }
                            
                            VStack(spacing: 8) {
                                Circle()
                                    .stroke(AppColors.mutedBlue.opacity(0.7), lineWidth: 3)
                                    .frame(width: 40, height: 40)
                                    .overlay(
                                        Text("🕳️")
                                            .font(.system(size: 20))
                                    )
                                
                                Text("\(record.holeCount)")
                                    .font(.system(size: 24, weight: .bold, design: .rounded))
                                    .foregroundColor(AppColors.mutedBlue)
                                
                                Text("釘孔")
                                    .font(.system(size: 12, weight: .medium, design: .rounded))
                                    .foregroundColor(AppColors.lightGraphite)
                            }
                            
                            VStack(spacing: 8) {
                                Circle()
                                    .fill(AppColors.mutedGreen.opacity(0.7))
                                    .frame(width: 40, height: 40)
                                    .overlay(
                                        Text("📊")
                                            .font(.system(size: 20))
                                    )
                                
                                Text("\(record.emotionLogs.count)")
                                    .font(.system(size: 24, weight: .bold, design: .rounded))
                                    .foregroundColor(AppColors.mutedGreen)
                                
                                Text("總記錄")
                                    .font(.system(size: 12, weight: .medium, design: .rounded))
                                    .foregroundColor(AppColors.lightGraphite)
                            }
                        }
                    }
                    .padding(20)
                    .background(AppColors.cardBackground)
                    .cornerRadius(16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(AppColors.lightGraphite.opacity(0.2), lineWidth: 1)
                    )
                    .shadow(color: AppColors.darkGraphite.opacity(0.1), radius: 6, x: 0, y: 3)
                    
                    // 分隔線
                    Rectangle()
                        .fill(AppColors.lightGraphite.opacity(0.3))
                        .frame(height: 1)
                        .padding(.horizontal, 20)
                    
                    // 情緒記錄詳細列表
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Rectangle()
                                .fill(AppColors.darkGraphite)
                                .frame(width: 3, height: 16)
                            
                            Text("情緒記錄詳細")
                                .font(.system(size: 18, weight: .medium, design: .rounded))
                                .foregroundColor(AppColors.woodenBrown)
                            
                            Spacer()
                        }
                        
                        if record.emotionLogs.isEmpty {
                            VStack(spacing: 12) {
                                Text("📝")
                                    .font(.system(size: 40))
                                    .opacity(0.3)
                                
                                Text("此籬笆沒有情緒記錄")
                                    .font(.system(size: 16, weight: .medium, design: .rounded))
                                    .foregroundColor(AppColors.lightGraphite)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(40)
                            .background(AppColors.cardBackground)
                            .cornerRadius(12)
                        } else {
                            LazyVStack(spacing: 8) {
                                ForEach(record.emotionLogs.reversed()) { log in
                                    DetailLogRow(log: log)
                                }
                            }
                        }
                    }
                    
                    Spacer(minLength: 40)
                }
                .padding()
            }
        }
        .navigationTitle("籬笆詳細")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - 詳細記錄行組件
struct DetailLogRow: View {
    let log: EmotionLog
    
    var body: some View {
        HStack(spacing: 12) {
            // 情緒圖示
            Circle()
                .fill(log.action == "釘子" ? AppColors.mutedRed.opacity(0.2) : AppColors.mutedBlue.opacity(0.2))
                .frame(width: 32, height: 32)
                .overlay(
                    Text(log.action == "釘子" ? "💢" : "😌")
                        .font(.system(size: 16))
                )
            
            // 文字內容
            VStack(alignment: .leading, spacing: 2) {
                Text(log.action == "釘子" ? "發脾氣" : "冷靜下來")
                    .font(.system(size: 15, weight: .medium, design: .rounded))
                    .foregroundColor(log.action == "釘子" ? AppColors.mutedRed : AppColors.mutedBlue)
                
                Text(log.date.formatted(.dateTime.hour().minute().second()))
                    .font(.system(size: 12, weight: .regular, design: .monospaced))
                    .foregroundColor(AppColors.lightGraphite)
            }
            
            Spacer()
            
            // 狀態指示器
            Circle()
                .fill(log.action == "釘子" ? AppColors.mutedRed.opacity(0.7) : AppColors.mutedBlue.opacity(0.7))
                .frame(width: 6, height: 6)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(AppColors.cardBackground)
        .cornerRadius(10)
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(AppColors.lightGraphite.opacity(0.15), lineWidth: 1)
        )
    }
}

#Preview("籬笆詳細頁面") {
    NavigationStack {
        ArchiveDetailView(record: ArchivedFenceRecord(
            timestamp: Date(),
            nailCount: 12,
            holeCount: 8,
            emotionLogs: [
                EmotionLog(date: Date().addingTimeInterval(-3600), action: "釘子"),
                EmotionLog(date: Date().addingTimeInterval(-3300), action: "釘子"),
                EmotionLog(date: Date().addingTimeInterval(-3000), action: "拔釘子"),
                EmotionLog(date: Date().addingTimeInterval(-2700), action: "釘子"),
                EmotionLog(date: Date().addingTimeInterval(-2400), action: "拔釘子"),
                EmotionLog(date: Date().addingTimeInterval(-2100), action: "拔釘子")
            ]
        ))
    }
}

#Preview("籬笆詳細頁面 - 空記錄") {
    NavigationStack {
        ArchiveDetailView(record: ArchivedFenceRecord(
            timestamp: Date(),
            nailCount: 0,
            holeCount: 0,
            emotionLogs: []
        ))
    }
}
