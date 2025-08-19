//
//  ArchiveListView.swift
//  Nail2
//
//  Created by user29 on 2025/8/1.

//歷史籬笆紀錄
import SwiftUI

struct ArchiveListView: View {
    let archivedLogs: [ArchivedFenceRecord]

    var body: some View {
        NavigationStack {
            List {
                ForEach(archivedLogs.reversed()) { record in
                    NavigationLink(destination: ArchiveDetailView(record: record)) {
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text("🕰️ \(record.timestamp.formatted(.dateTime.month().day().hour().minute()))")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            
                            HStack {
                                Text("釘子：\(record.nailCount)，釘孔：\(record.holeCount)")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                Spacer()
                                Text("\(record.emotionLogs.count) 筆記錄")
                                    .font(.caption)
                                    .foregroundColor(.blue)
                            }
                        }
                        .padding(.vertical, 6)
                    }
                }
            }
        }
        .navigationTitle("📦 歷史籬笆記錄")
        .navigationBarTitleDisplayMode(.large)
    }
}
