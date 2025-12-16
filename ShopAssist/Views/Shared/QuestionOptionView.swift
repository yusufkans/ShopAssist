//
//  QuestionOptionView.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import SwiftUI

// MARK: - Single Selectable Option
public struct QuestionOptionView: View {
    private let option: AnswerOption
    private let isSelected: Bool
    private let action: () -> Void

    // UI constants
    private enum Constants {
        static let cornerRadius: CGFloat = 16
        static let borderWidth: CGFloat  = 2
    }

    public init(option: AnswerOption,
                isSelected: Bool,
                action: @escaping () -> Void) {
        self.option     = option
        self.isSelected = isSelected
        self.action     = action
    }

    public var body: some View {
        Button {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                action()
            }
        } label: {
            Text(option.title)
                .font(.body)
                .multilineTextAlignment(.center)
                .padding(.vertical, 10)
                .padding(.horizontal, 14)
                .frame(maxWidth: .infinity)
                .background(
                    RoundedRectangle(cornerRadius: Constants.cornerRadius, style: .continuous)
                        .fill(isSelected ? Color.green.opacity(0.25) : Color.white)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: Constants.cornerRadius, style: .continuous)
                        .strokeBorder(
                            isSelected ? Color.green : Color.secondary.opacity(0.3),
                            lineWidth: Constants.borderWidth
                        )
                )
                .clipShape(RoundedRectangle(cornerRadius: Constants.cornerRadius, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Preview (Debug only)
#if DEBUG
struct AnswerOptionView_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 20) {
            QuestionOptionView(
                option: AnswerOption("Seçilmemiş seçenek"),
                isSelected: false,
                action: {}
            )
            QuestionOptionView(
                option: AnswerOption("Seçilmiş seçenek"),
                isSelected: true,
                action: {}
            )
        }
        .padding()
        .previewLayout(.sizeThatFits)
    }
}
#endif
