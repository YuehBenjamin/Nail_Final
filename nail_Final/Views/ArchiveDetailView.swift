//
//  ArchiveDetailView.swift
//  Nail2
//
//  Created by user29 on 2025/8/1.

//歷史籬笆詳細頁面
import SwiftUI

struct ArchiveDetailView: View {
    let record: ArchivedFenceRecord
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                // 籬笆資訊卡片
                VStack(spacing: 12) {
                    Text("📅 \(record.timestamp.formatted(.dateTime.month().day().hour().minute()))")
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    HStack(spacing: 30) {
                        VStack {
                            Text("🔨")
                                .font(.title)
                            Text("\(record.nailCount)")
                                .font(.title2)
                                .fontWeight(.bold)
                            Text("釘子")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        
                        VStack {
                            Text("🕳️")
                                .font(.title)
                            Text("\(record.holeCount)")
                                .font(.title2)
                                .fontWeight(.bold)
                            Text("釘孔")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        
                        VStack {
                            Text("📊")
                                .font(.title)
                            Text("\(record.emotionLogs.count)")
                                .font(.title2)
                                .fontWeight(.bold)
                            Text("總記錄")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(16)
                .padding(.horizontal)
                
                Divider()
                    .padding(.horizontal)
                
                // 情緒記錄詳細列表
                VStack(alignment: .leading, spacing: 16) {
                    Text("📋 情緒記錄詳細")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    if record.emotionLogs.isEmpty {
                        Text("此籬笆沒有情緒記錄")
                            .font(.body)
                            .foregroundColor(.gray)
                            .frame(maxWidth: .infinity, alignment: .center)
                            .padding()
                    } else {
                        LazyVStack(spacing: 8) {
                            ForEach(record.emotionLogs.reversed()) { log in
                                HStack {
                                    Text(log.action == "釘子" ? "💢 發脾氣" : "😌 冷靜下來")
                                        .foregroundColor(log.action == "釘子" ? .red : .blue)
                                    Spacer()
                                    Text(log.date.formatted(.dateTime.hour().minute().second()))
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                .padding(.vertical, 6)
                                .padding(.horizontal)
                                .background(Color.gray.opacity(0.05))
                                .cornerRadius(8)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                
                Spacer(minLength: 40)
            }
        }
        .navigationTitle("籬笆詳細")
        .navigationBarTitleDisplayMode(.inline)
    }
}
