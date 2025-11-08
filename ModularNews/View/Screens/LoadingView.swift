//
//  LoadingView.swift
//  DadJokes
//
//  Created by Engin Bolat on 14.10.2025.
//

import SwiftUI
import DesignSystem

struct LoadingView: View {
    var body: some View {
        VStack(spacing: DesignSystem.Spacing.medium) {
            ProgressView()
                .scaleEffect(1.2)
            Text("Loading joke...")
                .font(.system(size: DesignSystem.FontSize.caption))
                .foregroundColor(.secondary)
        }
        .padding(DesignSystem.Spacing.large)
    }
}

#Preview {
    LoadingView()
}
