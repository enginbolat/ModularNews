//
//  ErrorBottomSheet.swift
//  ModularNews
//
//  Created by Engin Bolat on 15.10.2025.
//

import SwiftUI
import DesignSystem

struct ErrorBottomSheet: View {
    let errorMessage: String
    let onDismiss: () -> Void
    
    var body: some View {
            VStack(spacing: DesignSystem.Spacing.medium) {
                // Error icon
                Image(systemName: "exclamationmark.triangle.fill")
                    .font(.system(size: DesignSystem.IconSize.extraLarge))
                    .foregroundColor(.red)
                
                // Error message
                Text(errorMessage)
                    .font(.system(size: DesignSystem.FontSize.large, weight: .medium))
                    .multilineTextAlignment(.center)
                    .foregroundColor(.primary)
                
                // Dismiss button
                Button(action: onDismiss) {
                    Text("OK")
                        .font(.system(size: DesignSystem.FontSize.medium, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, DesignSystem.Spacing.medium)
                        .background(Color.blue)
                        .cornerRadius(DesignSystem.CornerRadius.medium)
                }
            }
            .padding(.horizontal, DesignSystem.Spacing.large)
            .padding(.bottom, DesignSystem.Spacing.large)
    }
}

// Extension to apply corner radius to specific corners
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

#Preview {
    ErrorBottomSheet(
        errorMessage: "Oops... there is an error",
        onDismiss: {}
    )
}
