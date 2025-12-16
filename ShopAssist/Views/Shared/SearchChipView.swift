//
//  SearchChipView.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import SwiftUI

public struct SearchChipView: View {
    let category: SearchCategory
    let isSelected: Bool
    let action: () -> Void

    private enum Constants {
        static let cornerRadius: CGFloat = 16
        static let borderWidth: CGFloat = 2
    }

    public var body: some View {
        Button {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                action()
            }
        } label: {
            Text(category.name)
                .font(.subheadline.weight(.medium))
                .padding(.vertical, 8)
                .padding(.horizontal, 16)
                .background(
                    RoundedRectangle(cornerRadius: Constants.cornerRadius, style: .continuous)
                        .fill(isSelected ? .logoBlue.opacity(0.25) : Color.white)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: Constants.cornerRadius, style: .continuous)
                        .strokeBorder(
                            isSelected ? .logoBlue : Color.secondary.opacity(0.3),
                            lineWidth: Constants.borderWidth
                        )
                )
        }
        .buttonStyle(.plain)
    }
}
