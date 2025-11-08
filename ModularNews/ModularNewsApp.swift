//
//  ModularNewsApp.swift
//  ModularNews
//
//  Created by Engin Bolat on 15.10.2025.
//

import SwiftUI
import DesignSystem
import NetworkLayer

@main
struct ModularNewsApp: App {
    @StateObject private var errorManager = ErrorNotificationManager.shared
    
    var body: some Scene {
        WindowGroup {
            HomeView()
                .sheet(isPresented: $errorManager.showError) {
                    NetworkErrorSheet(errorManager: errorManager)
                }
        }
    }
}

//MARK: FullyErrorSheet

struct NetworkErrorSheet: View {
    var errorManager: ErrorNotificationManager
    
    var body: some View {
        VStack(spacing: 0) {
            ErrorBottomSheet(
                errorMessage: errorManager.errorMessage,
                onDismiss: {
                    errorManager.dismissError()
                }
            )
            .padding(.top, DesignSystem.Spacing.medium)
        }
        .presentationDetents([.height(200)])
        .presentationDragIndicator(.visible)
        .presentationBackground(.regularMaterial)
    }
}
