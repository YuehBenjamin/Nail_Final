//
//  DataPersistenceManager.swift
//  nail_Final
//
//  Created by YuehBenjamin on 2025/8/19.
//

import Foundation

class DataPersistenceManager {
    private static let userDefaults = UserDefaults.standard
    
    // MARK: - Keys
    private enum Keys {
        static let fence = "emotional_fence_data"
        static let logs = "emotion_logs_data"
        static let archivedLogs = "archived_logs_data"
    }
    
    // MARK: - Save Data
    
    /// 儲存籬笆資料
    static func saveFence(_ fence: [FenceNail]) {
        let fenceData = fence.map { nail in
            [
                "id": nail.id.uuidString,
                "isNail": nail.isNail,
                "offsetX": nail.offsetX,
                "offsetY": nail.offsetY
            ]
        }
        userDefaults.set(fenceData, forKey: Keys.fence)
    }
    
    /// 儲存情緒記錄
    static func saveLogs(_ logs: [EmotionLog]) {
        let logsData = logs.map { log in
            [
                "id": log.id.uuidString,
                "date": log.date.timeIntervalSince1970,
                "action": log.action
            ]
        }
        userDefaults.set(logsData, forKey: Keys.logs)
    }
    
    /// 儲存歷史檔案
    static func saveArchivedLogs(_ archivedLogs: [ArchivedFenceRecord]) {
        let archiveData = archivedLogs.map { record in
            let emotionLogsData = record.emotionLogs.map { log in
                [
                    "id": log.id.uuidString,
                    "date": log.date.timeIntervalSince1970,
                    "action": log.action
                ]
            }
            
            return [
                "id": record.id.uuidString,
                "timestamp": record.timestamp.timeIntervalSince1970,
                "nailCount": record.nailCount,
                "holeCount": record.holeCount,
                "emotionLogs": emotionLogsData
            ]
        }
        userDefaults.set(archiveData, forKey: Keys.archivedLogs)
    }
    
    // MARK: - Load Data
    
    /// 載入籬笆資料
    static func loadFence() -> [FenceNail] {
        guard let fenceData = userDefaults.array(forKey: Keys.fence) as? [[String: Any]] else {
            return []
        }
        
        return fenceData.compactMap { data -> FenceNail? in
            guard let idString = data["id"] as? String,
                  let id = UUID(uuidString: idString),
                  let isNail = data["isNail"] as? Bool,
                  let offsetX = data["offsetX"] as? CGFloat,
                  let offsetY = data["offsetY"] as? CGFloat else {
                return nil
            }
            
            return FenceNail(
                id: id,
                isNail: isNail,
                offsetX: offsetX,
                offsetY: offsetY
            )
        }
    }
    
    /// 載入情緒記錄
    static func loadLogs() -> [EmotionLog] {
        guard let logsData = userDefaults.array(forKey: Keys.logs) as? [[String: Any]] else {
            return []
        }
        
        return logsData.compactMap { data -> EmotionLog? in
            guard let idString = data["id"] as? String,
                  let id = UUID(uuidString: idString),
                  let dateInterval = data["date"] as? TimeInterval,
                  let action = data["action"] as? String else {
                return nil
            }
            
            return EmotionLog(
                id: id,
                date: Date(timeIntervalSince1970: dateInterval),
                action: action
            )
        }
    }
    
    /// 載入歷史檔案
    static func loadArchivedLogs() -> [ArchivedFenceRecord] {
        guard let archiveData = userDefaults.array(forKey: Keys.archivedLogs) as? [[String: Any]] else {
            return []
        }
        
        return archiveData.compactMap { data -> ArchivedFenceRecord? in
            guard let idString = data["id"] as? String,
                  let id = UUID(uuidString: idString),
                  let timestampInterval = data["timestamp"] as? TimeInterval,
                  let nailCount = data["nailCount"] as? Int,
                  let holeCount = data["holeCount"] as? Int,
                  let emotionLogsData = data["emotionLogs"] as? [[String: Any]] else {
                return nil
            }
            
            let emotionLogs = emotionLogsData.compactMap { logData -> EmotionLog? in
                guard let logIdString = logData["id"] as? String,
                      let logId = UUID(uuidString: logIdString),
                      let logDateInterval = logData["date"] as? TimeInterval,
                      let logAction = logData["action"] as? String else {
                    return nil
                }
                
                return EmotionLog(
                    id: logId,
                    date: Date(timeIntervalSince1970: logDateInterval),
                    action: logAction
                )
            }
            
            return ArchivedFenceRecord(
                id: id,
                timestamp: Date(timeIntervalSince1970: timestampInterval),
                nailCount: nailCount,
                holeCount: holeCount,
                emotionLogs: emotionLogs
            )
        }
    }
    
    // MARK: - Clear Data (for testing or reset purposes)
    
    /// 清除所有儲存的資料
    static func clearAllData() {
        userDefaults.removeObject(forKey: Keys.fence)
        userDefaults.removeObject(forKey: Keys.logs)
        userDefaults.removeObject(forKey: Keys.archivedLogs)
    }
}
