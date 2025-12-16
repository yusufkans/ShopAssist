//
//  CardStyle.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import SwiftUI

// MARK: - Card Decorator
struct CardStyle: ViewModifier {
    let layout: CardLayout

    func body(content: Content) -> some View {
        content
            .padding(20)
            .frame(width: layout.width)
            .background(
                RoundedRectangle(cornerRadius: layout.cornerRadius, style: .continuous)
                    .fill(.ultraThinMaterial)
            )
            .overlay(
                RoundedRectangle(cornerRadius: layout.cornerRadius, style: .continuous)
                    .stroke(LinearGradient.answerBorder, lineWidth: layout.borderWidth)
            )
            .clipShape(RoundedRectangle(cornerRadius: layout.cornerRadius, style: .continuous))
            .shadow(radius: 10, y: 5)
            .fixedSize(horizontal: false, vertical: true)
    }
}

struct CardLayout {
    let width: CGFloat
    let cornerRadius: CGFloat
    let borderWidth: CGFloat

    static let `default` = CardLayout(width: 360,
                                      cornerRadius: 24,
                                      borderWidth: 4)
}
