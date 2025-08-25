//
//  nail_FinalApp.swift
//  nail_Final
//
//  Created by user29 on 2025/8/19.
//

import SwiftUI

@main
struct nail_FinalApp: App {
    @StateObject private var viewModel = EmotionalFenceViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
                .onReceive(NotificationCenter.default.publisher(for: UIApplication.willResignActiveNotification)) { _ in
                    // App 即將進入背景時儲存資料
                    viewModel.saveDataManually()
                }
                .onReceive(NotificationCenter.default.publisher(for: UIApplication.willTerminateNotification)) { _ in
                    // App 即將關閉時儲存資料
                    viewModel.saveDataManually()
                }
        }
    }
}
