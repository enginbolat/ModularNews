# DesignSystem

A modular design system with reusable UI components and styling.

## Version
0.1.0

## Description
DesignSystem provides a comprehensive set of reusable UI components, colors, typography, and styling utilities to maintain consistency across your iOS/macOS applications.

## Features
- Reusable UI components
- Consistent color palette
- Typography system
- Spacing and layout utilities
- Dark mode support
- Accessibility features

## Usage
```swift
import DesignSystem

// Use predefined colors
let primaryColor = DesignSystem.Colors.primary
let backgroundColor = DesignSystem.Colors.background

// Use typography
let titleFont = DesignSystem.Typography.title
let bodyFont = DesignSystem.Typography.body

// Use spacing
let padding = DesignSystem.Spacing.medium
let margin = DesignSystem.Spacing.large

// Use components
let button = DesignSystem.Button.primary(title: "Click Me")
let card = DesignSystem.Card(content: "Card content")
```

## Requirements
- iOS 16.0+
- macOS 15.0+
- Swift 6.2+
