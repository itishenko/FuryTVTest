//
//  DesignTokens.swift
//  FuryTVTest
//
//  Design tokens for consistent spacing and sizing
//

import Foundation
import CoreGraphics

enum DesignTokens {
    // MARK: - Spacing
    enum Spacing {
        static let xs: CGFloat = 8
        static let sm: CGFloat = 12
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
    }
    
    // MARK: - Poster Sizes
    enum PosterSize {
        static let width: CGFloat = 160
        static let height: CGFloat = 240
        static let cornerRadius: CGFloat = 8
    }
    
    // MARK: - Typography
    enum Typography {
        static let railTitleSize: CGFloat = 24
        static let itemTitleSize: CGFloat = 14
    }
}

