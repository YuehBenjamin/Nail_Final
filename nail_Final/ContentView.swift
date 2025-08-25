//
//  ContentView.swift
//  nail_Final
//
//  Created by user29 on 2025/8/1.

//主畫面
import SwiftUI

struct ContentView: View {
    @EnvironmentObject var viewModel: EmotionalFenceViewModel
    @StateObject private var alertState = AlertState()
    @StateObject private var navigationState = NavigationState()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // 🪵 木質多層線條標題
                    WoodenGraphiteLayeredTitle()
                        .padding(.top)

                    // 籬笆區域
                    FenceView(fence: viewModel.fence, rows: FenceConfiguration.rows)

                    // 🎨 沉穩色調按鈕區域
                    MutedButtonsView(
                        onAddNail: handleAddNail,
                        onRemoveNail: handleRemoveNail
                    )
                    .disabled(viewModel.isAnimating)  // 動畫期間禁用按鈕

                    // 🎨 沉穩色調狀態顯示
                    MutedStatusView(nailCount: viewModel.nailCount, holeCount: viewModel.holeCount)

                    // 🎨 沉穩色調測試按鈕
                    #if DEBUG
                    MutedDebugButton {
                        viewModel.clearAllData()
                    }
                    #endif

                    // 🎨 沉穩分隔線
                    MutedDivider()
                        .padding(.top, 10)

                    // 🎨 沉穩色調歷史紀錄區域
                    MutedHistorySection(logs: viewModel.logs, onShowArchive: {
                        navigationState.showArchive()
                    })

                    Spacer(minLength: 40)
                }
            }
            .background(AppColors.softBackground)  // 🎨 整體背景色
            .navigationDestination(isPresented: $navigationState.showArchiveView) {
                ArchiveListView(archivedLogs: viewModel.archivedLogs)
            }
            .emotionalFenceAlerts(
                alertState: alertState,
                onConfirmAddNail: confirmAddNail,
                onConfirmRemoveNail: confirmRemoveNail,
                onResetFence: confirmResetFence
            )
        }
    }

    // MARK: - Event Handlers
    
    private func handleAddNail() {
        alertState.showAddNailConfirmation()
    }
    
    private func handleRemoveNail() {
        if viewModel.hasNailsToRemove {
            alertState.showRemoveNailConfirmation()
        }
    }
    
    private func confirmAddNail() {
        if !viewModel.performAddNail() {
            alertState.showFenceFullWarning()
        }
    }
    
    private func confirmRemoveNail() {
        viewModel.performRemoveNail()
    }
    
    private func confirmResetFence() {
        viewModel.resetFence()
    }
}

// MARK: - 木質多層線條標題組件
struct WoodenGraphiteLayeredTitle: View {
    @State private var pulse = false
    
    var body: some View {
        VStack(spacing: 14) {
            // 頂部雙線條
            VStack(spacing: 4) {
                Rectangle()
                    .fill(Color(red: 0.15, green: 0.15, blue: 0.15))
                    .frame(height: 1)
                    .frame(width: pulse ? 190 : 170)
                
                Rectangle()
                    .fill(Color(red: 0.20, green: 0.20, blue: 0.20))
                    .frame(height: 0.5)
                    .frame(width: pulse ? 160 : 180)
            }
            .animation(.easeInOut(duration: 3.8).repeatForever(autoreverses: true), value: pulse)
            
            // 木質文字
            Text("Emotional Fence")
                .font(.system(size: 32, weight: .medium, design: .rounded))
                .foregroundColor(Color(red: 0.34, green: 0.24, blue: 0.14))
                .shadow(color: Color(red: 0.4, green: 0.3, blue: 0.2).opacity(0.22), radius: 4)
                .kerning(1.8)
                .scaleEffect(pulse ? 1.002 : 1.0)
                .animation(.easeInOut(duration: 3.8).repeatForever(autoreverses: true), value: pulse)
            
            // 底部雙線條
            VStack(spacing: 4) {
                Rectangle()
                    .fill(Color(red: 0.20, green: 0.20, blue: 0.20))
                    .frame(height: 0.5)
                    .frame(width: pulse ? 180 : 160)
                
                Rectangle()
                    .fill(Color(red: 0.15, green: 0.15, blue: 0.15))
                    .frame(height: 1)
                    .frame(width: pulse ? 170 : 190)
            }
            .animation(.easeInOut(duration: 3.8).repeatForever(autoreverses: true), value: pulse)
        }
        .onAppear {
            pulse = true
        }
    }
}

// MARK: - 🎨 色彩配置
struct AppColors {
    // 主要木質色調
    static let woodenBrown = Color(red: 0.34, green: 0.24, blue: 0.14)
    static let lightWooden = Color(red: 0.45, green: 0.35, blue: 0.25)
    
    // 石墨灰色調
    static let darkGraphite = Color(red: 0.15, green: 0.15, blue: 0.15)
    static let lightGraphite = Color(red: 0.25, green: 0.25, blue: 0.25)
    
    // 功能色調（沉穩版本）
    static let mutedRed = Color(red: 0.6, green: 0.3, blue: 0.3)        // 沉穩紅（釘釘子）
    static let mutedBlue = Color(red: 0.3, green: 0.4, blue: 0.5)       // 沉穩藍（拔釘子）
    static let mutedGreen = Color(red: 0.4, green: 0.5, blue: 0.4)      // 沉穩綠（成功）
    
    // 背景色調
    static let softBackground = Color(red: 0.95, green: 0.94, blue: 0.92)
    static let cardBackground = Color(red: 0.98, green: 0.97, blue: 0.95)
}

// MARK: - 🎨 沉穩色調按鈕區域
struct MutedButtonsView: View {
    let onAddNail: () -> Void
    let onRemoveNail: () -> Void
    
    var body: some View {
        VStack(spacing: 12) {
            // 釘釘子按鈕 - 沉穩紅色
            Button(action: onAddNail) {
                HStack(spacing: 8) {
                    Text("🔨")
                        .font(.system(size: 18))
                    Text("我發脾氣了")
                        .font(.system(size: 16, weight: .medium, design: .rounded))
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(AppColors.mutedRed.opacity(0.15))
                .foregroundColor(AppColors.mutedRed)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(AppColors.mutedRed.opacity(0.3), lineWidth: 1)
                )
                .cornerRadius(12)
            }

            // 拔釘子按鈕 - 沉穩藍色
            Button(action: onRemoveNail) {
                HStack(spacing: 8) {
                    Text("🌱")
                        .font(.system(size: 18))
                    Text("我冷靜了")
                        .font(.system(size: 16, weight: .medium, design: .rounded))
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(AppColors.mutedBlue.opacity(0.15))
                .foregroundColor(AppColors.mutedBlue)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(AppColors.mutedBlue.opacity(0.3), lineWidth: 1)
                )
                .cornerRadius(12)
            }
        }
        .padding(.horizontal)
    }
}

// MARK: - 🎨 沉穩色調狀態顯示
struct MutedStatusView: View {
    let nailCount: Int
    let holeCount: Int
    
    var body: some View {
        HStack(spacing: 20) {
            // 釘子數量
            HStack(spacing: 6) {
                Circle()
                    .fill(AppColors.mutedRed.opacity(0.7))
                    .frame(width: 8, height: 8)
                Text("釘子：\(nailCount)")
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundColor(AppColors.darkGraphite)
            }
            
            Rectangle()
                .fill(AppColors.lightGraphite.opacity(0.3))
                .frame(width: 1, height: 12)
            
            // 釘孔數量
            HStack(spacing: 6) {
                Circle()
                    .stroke(AppColors.mutedBlue.opacity(0.7), lineWidth: 2)
                    .frame(width: 8, height: 8)
                Text("釘孔：\(holeCount)")
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundColor(AppColors.darkGraphite)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(AppColors.cardBackground)
        .cornerRadius(20)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(AppColors.lightGraphite.opacity(0.2), lineWidth: 1)
        )
    }
}

// MARK: - 🎨 沉穩色調測試按鈕
struct MutedDebugButton: View {
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Text("🗑️")
                    .font(.system(size: 14))
                Text("清空資料 (測試用)")
                    .font(.system(size: 13, weight: .medium, design: .rounded))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(AppColors.mutedRed.opacity(0.1))
            .foregroundColor(AppColors.mutedRed)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(AppColors.mutedRed.opacity(0.3), lineWidth: 1)
            )
            .cornerRadius(8)
        }
    }
}

// MARK: - 🎨 沉穩分隔線
struct MutedDivider: View {
    var body: some View {
        Rectangle()
            .fill(AppColors.lightGraphite.opacity(0.2))
            .frame(height: 1)
            .padding(.horizontal, 40)
    }
}

// MARK: - 🎨 沉穩色調歷史紀錄區域
struct MutedHistorySection: View {
    let logs: [EmotionLog]
    let onShowArchive: () -> Void
    
    var body: some View {
        VStack(spacing: 16) {
            // 標題
            HStack {
                Rectangle()
                    .fill(AppColors.darkGraphite)
                    .frame(width: 3, height: 16)
                
                Text("情緒記錄")
                    .font(.system(size: 18, weight: .medium, design: .rounded))
                    .foregroundColor(AppColors.woodenBrown)
                
                Spacer()
            }
            .padding(.horizontal)

            // 記錄列表
            ScrollView {
                MutedLogListView(logs: logs)
                    .padding(.horizontal)
            }
            .frame(height: 150)

            // 歷史紀錄按鈕
            Button(action: onShowArchive) {
                HStack(spacing: 8) {
                    Image(systemName: "archivebox")
                        .font(.system(size: 16, weight: .medium))
                    Text("查看歷史籬笆")
                        .font(.system(size: 16, weight: .medium, design: .rounded))
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(AppColors.woodenBrown.opacity(0.1))
                .foregroundColor(AppColors.woodenBrown)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(AppColors.woodenBrown.opacity(0.2), lineWidth: 1)
                )
                .cornerRadius(12)
                .padding(.horizontal)
            }
        }
    }
}

// MARK: - 🎨 沉穩色調記錄列表
struct MutedLogListView: View {
    let logs: [EmotionLog]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ForEach(logs.reversed()) { log in
                HStack {
                    // 情緒圖示和文字
                    HStack(spacing: 8) {
                        Circle()
                            .fill(log.action == "釘子" ? AppColors.mutedRed.opacity(0.7) : AppColors.mutedBlue.opacity(0.7))
                            .frame(width: 8, height: 8)
                        
                        Text(log.action == "釘子" ? "發脾氣" : "冷靜下來")
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                            .foregroundColor(log.action == "釘子" ? AppColors.mutedRed : AppColors.mutedBlue)
                    }
                    
                    Spacer()
                    
                    // 時間
                    Text(log.date, style: .time)
                        .font(.system(size: 12, weight: .regular, design: .monospaced))
                        .foregroundColor(AppColors.lightGraphite)
                }
                .padding(.vertical, 6)
                .padding(.horizontal, 12)
                .background(AppColors.cardBackground)
                .cornerRadius(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(AppColors.lightGraphite.opacity(0.1), lineWidth: 1)
                )
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(EmotionalFenceViewModel())
}
