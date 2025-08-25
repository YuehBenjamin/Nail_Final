//
//  ArchivedFenceRecord.swift
//  nail_Final
//
//  Created by user29 on 2025/8/1.

//
import Foundation

struct ArchivedFenceRecord: Identifiable {
    let id: UUID
    let timestamp: Date
    let nailCount: Int
    let holeCount: Int
    let emotionLogs: [EmotionLog]  // 👈 新增：保存當時的情緒記錄
    
    // 修正：移除原本的 let id = UUID()，改用初始化器
    init(id: UUID = UUID(), timestamp: Date, nailCount: Int, holeCount: Int, emotionLogs: [EmotionLog]) {
        self.id = id
        self.timestamp = timestamp
        self.nailCount = nailCount
        self.holeCount = holeCount
        self.emotionLogs = emotionLogs
    }
}
