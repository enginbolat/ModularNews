//
//  DesignSystem.swift
//  DadJokes
//
//  Created by Engin Bolat on 14.10.2025.
//

import SwiftUI

public enum DesignSystem {
    
    // MARK: - Spacing (Padding & Margin)
    public  enum Spacing {
        // Micro spacing - for very small gaps
        public static let micro: CGFloat = 4
        
        // Small spacing - for small gaps (between buttons)
        public static let small: CGFloat = 8
        
        // Medium spacing - for medium gaps (card padding)
        public static let medium: CGFloat = 16
        
        // Large spacing - for large gaps (between sections)
        public static let large: CGFloat = 24
        
        // Extra large spacing - for very large gaps (page margins)
        public static let extraLarge: CGFloat = 32
        
        // Massive spacing - for huge gaps (main containers)
        public static let massive: CGFloat = 48
    }
    
    // MARK: - Corner Radius
    public enum CornerRadius {
        // Small radius - for small rounded corners (buttons)
        public static let small: CGFloat = 8
        
        // Medium radius - for medium rounded corners (cards)
        public static let medium: CGFloat = 12
        
        // Large radius - for large rounded corners (modals)
        public static let large: CGFloat = 16
        
        // Extra large radius - for very large rounded corners (big cards)
        public static let extraLarge: CGFloat = 24
    }
    
    // MARK: - Font Sizes
    public enum FontSize {
        // Caption - for very small texts
        public static let caption: CGFloat = 12
        
        // Small - for small texts
        public static let small: CGFloat = 14
        
        // Medium - for normal texts
        public static let medium: CGFloat = 16
        
        // Large - for large texts
        public static let large: CGFloat = 18
        
        // Extra large - for title texts
        public static let extraLarge: CGFloat = 24
        
        // Massive - for main titles
        public static let massive: CGFloat = 32
    }
    
    // MARK: - Icon Sizes
    public enum IconSize {
        // Small icons - for small icons
        public static let small: CGFloat = 16
        
        // Medium icons - for medium icons
        public static let medium: CGFloat = 24
        
        // Large icons - for large icons
        public static let large: CGFloat = 32
        
        // Extra large icons - for very large icons
        public static let extraLarge: CGFloat = 48
    }
}
