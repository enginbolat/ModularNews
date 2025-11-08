//
//  HomeView.swift
//  DadJokes
//
//  Created by Engin Bolat on 14.10.2025.
//

import SwiftUI
import DesignSystem

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .center, spacing: DesignSystem.Spacing.large) {
                if viewModel.loading {
                    LoadingView()
                } else {
                    VStack(spacing: DesignSystem.Spacing.medium) {
                        Image(systemName: "face.smiling")
                            .font(.system(size: DesignSystem.IconSize.extraLarge))
                            .foregroundColor(.yellow)
                        
                        Text(viewModel.joke?.joke ?? "No Joke Found")
                            .font(.system(size: DesignSystem.FontSize.medium))
                            .multilineTextAlignment(.center)
                            .padding(DesignSystem.Spacing.medium)
                            .background(Color(.systemGray6))
                            .cornerRadius(DesignSystem.CornerRadius.medium)
                    }
                }
            }
            .padding(DesignSystem.Spacing.extraLarge)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { viewModel.refreshJoke() }) {
                        Image(systemName: "arrow.clockwise")
                            .foregroundColor(.primary)
                    }
                }
            }
        }.onAppear {
            viewModel.fetchJoke()
        }
    }
}

#Preview {
    HomeView()
}
