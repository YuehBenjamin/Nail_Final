//
//  ContentView.swift
//  Nail2
//
//  Created by user29 on 2025/8/1.

//主畫面
import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = EmotionalFenceViewModel()
    @StateObject private var alertState = AlertState()
    @StateObject private var navigationState = NavigationState()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    Text("Emotional Fence")
                        .font(.largeTitle)
                        .padding(.top)

                    // 籬笆區域
                    FenceView(fence: viewModel.fence, rows: FenceConfiguration.rows)

                    // 按鈕區域
                    ButtonsView(
                        onAddNail: handleAddNail,
                        onRemoveNail: handleRemoveNail
                    )
                    .disabled(viewModel.isAnimating)  // 動畫期間禁用按鈕

                    // 狀態顯示
                    StatusView(nailCount: viewModel.nailCount, holeCount: viewModel.holeCount)

                    Divider().padding(.top, 10)

                    // 歷史紀錄區域
                    HistorySection(logs: viewModel.logs, onShowArchive: {
                        navigationState.showArchive()
                    })

                    Spacer(minLength: 40)
                }
            }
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

#Preview {
    ContentView()
}
