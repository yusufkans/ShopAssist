//
//  LinearGradient+Border.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import SwiftUI

extension LinearGradient {
    static let answerBorder = LinearGradient(
        colors: [
            Color.accentColor.opacity(0.9),
            Color.blue.opacity(0.8),
            Color.purple.opacity(0.9)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let pageBackground = LinearGradient(
        colors: [
            Color.mainTeal.opacity(0.5),
            Color.mainGreen.opacity(0.5),
            Color.mainYellow.opacity(0.5)
        ],
        startPoint: .topTrailing,
        endPoint:   .bottomLeading
    )
    
    static let logoGradient = LinearGradient(
        colors: [
            .purple,
            .blue,
            .green
        ],
        startPoint: .leading,
        endPoint: .trailing
    )
}
