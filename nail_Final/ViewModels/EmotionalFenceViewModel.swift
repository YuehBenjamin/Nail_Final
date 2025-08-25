//
//  EmotionalFenceViewModel.swift   主要業務邏輯
//  nail_Final
//
//  Created by user29 on 2025/8/18.
//

import SwiftUI
import Foundation

@MainActor
class EmotionalFenceViewModel: ObservableObject {
    @Published var fence: [FenceNail] = []
    @Published var logs: [EmotionLog] = []
    @Published var archivedLogs: [ArchivedFenceRecord] = []
    @Published var isAnimating = false
    
    // 使用配置管理
    private var fenceLimit: Int {
        return FenceConfiguration.testFenceLimit  // 測試用
//         return FenceConfiguration.normalFenceLimit  // 正常使用時改成這個
    }
    
    // 初始化時載入資料
    init() {
        loadData()
    }
    
    // 檢查是否有釘子可以拔
    var hasNailsToRemove: Bool {
        fence.contains { $0.isNail }
    }
    
    // 計算統計數據
    var nailCount: Int {
        fence.filter { $0.isNail }.count
    }
    
    var holeCount: Int {
        fence.filter { !$0.isNail }.count
    }
    
    // MARK: - Data Persistence
    
    /// 載入所有儲存的資料
    private func loadData() {
        fence = DataPersistenceManager.loadFence()
        logs = DataPersistenceManager.loadLogs()
        archivedLogs = DataPersistenceManager.loadArchivedLogs()
    }
    
    /// 儲存所有資料
    private func saveData() {
        DataPersistenceManager.saveFence(fence)
        DataPersistenceManager.saveLogs(logs)
        DataPersistenceManager.saveArchivedLogs(archivedLogs)
    }
    
    // MARK: - Actions
    
    func performAddNail() -> Bool {
        if fence.count >= fenceLimit {
            return false  // 需要顯示籬笆滿警告
        } else {
            addNailToFence()
            return true
        }
    }
    
    func addNailToFence() {
        isAnimating = true  // 開始動畫，禁用按鈕
        
        withAnimation {
            let offsetX = CGFloat.random(in: -2...2)
            let offsetY = CGFloat.random(in: -2...2)
            var newNail = FenceNail(isNail: true, offsetX: offsetX, offsetY: offsetY)
            newNail.animationPhase = 1
            newNail.isAnimating = true
            
            fence.append(newNail)
            logs.append(EmotionLog(date: Date(), action: "釘子"))
            
            // 儲存資料
            saveData()
            
            // 使用動畫管理器
            NailAnimationManager.performNailAnimation(fence: Binding(
                get: { self.fence },
                set: { self.fence = $0 }
            ), index: fence.count - 1)
        }
        
        // 動畫結束後重新啟用按鈕
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            self.isAnimating = false
        }
    }
    
    func performRemoveNail() {
        guard let index = fence.lastIndex(where: { $0.isNail }) else { return }
        
        isAnimating = true  // 開始動畫，禁用按鈕
        
        withAnimation {
            NailAnimationManager.performRemoveNailFeedback()
            
            fence[index].animationPhase = 4
            fence[index].isAnimating = true
            fence[index].isNail = false
            
            logs.append(EmotionLog(date: Date(), action: "拔釘子"))
            
            // 儲存資料
            saveData()
            
            // 統一動畫時間為 0.6 秒
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                if index < self.fence.count {
                    self.fence[index].isAnimating = false
                    self.fence[index].animationPhase = 0
                }
                self.isAnimating = false  // 動畫結束，重新啟用按鈕
            }
        }
    }
    
    func resetFence() {
        archivedLogs.append(ArchivedFenceRecord(
            timestamp: Date(),
            nailCount: nailCount,
            holeCount: holeCount,
            emotionLogs: logs
        ))
        
        fence.removeAll()
        logs.removeAll()
        
        // 儲存資料
        saveData()
        
        // 更換籬笆後，立即在新籬笆上釘釘子
        addNailToFence()
    }
    
    // MARK: - Manual Save (for app lifecycle events)
    
    /// 手動儲存資料（用於 App 進入背景或即將關閉時）
    func saveDataManually() {
        saveData()
    }
    
    /// 清除所有資料（用於重設或測試）
    func clearAllData() {
        fence.removeAll()
        logs.removeAll()
        archivedLogs.removeAll()
        DataPersistenceManager.clearAllData()
    }
}
