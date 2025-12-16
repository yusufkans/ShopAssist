//
//  AnswerOpenEndedView.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import SwiftUI

public struct AnswerOpenEndedView: View {
    @Binding private var text: String
    private let placeholder: String

    // UI constants
    private enum Constants {
        static let cornerRadius: CGFloat = 16
        static let borderWidth: CGFloat = 2
        static let minHeight: CGFloat = 44
    }

    public init(text: Binding<String>, placeholder: String) {
        self._text = text
        self.placeholder = placeholder
    }

    public var body: some View {
        ZStack(alignment: .leading) {
            if text.isEmpty {
                Text(placeholder)
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 18)
            }

            TextField("", text: $text, axis: .vertical)
                .textFieldStyle(.plain)
                .font(.body)
                .padding(.vertical, 10)
                .padding(.horizontal, 14)
                .frame(maxWidth: .infinity, minHeight: Constants.minHeight, alignment: .leading)
        }
        .background(
            RoundedRectangle(cornerRadius: Constants.cornerRadius, style: .continuous)
                .fill(text.isEmpty ? Color.white : Color.green.opacity(0.25))
        )
        .overlay(
            RoundedRectangle(cornerRadius: Constants.cornerRadius, style: .continuous)
                .strokeBorder(
                    text.isEmpty ? Color.secondary.opacity(0.3) : Color.green,
                    lineWidth: Constants.borderWidth
                )
        )
        .clipShape(RoundedRectangle(cornerRadius: Constants.cornerRadius, style: .continuous))
        .animation(.spring(response: 0.35, dampingFraction: 0.8), value: text.isEmpty)
    }
}

// MARK: - Preview (Debug only)
#if DEBUG
struct AnswerOpenEndedView_Previews: PreviewProvider {
    @State static var answerText: String = ""
    static var previews: some View {
        VStack(spacing: 20) {
            AnswerOpenEndedView(
                text: $answerText,
                placeholder: "Kendi cevabınızı yazın…"
            )
            AnswerOpenEndedView(
                text: .constant("Örnek girilmiş cevap"),
                placeholder: "Kendi cevabınızı yazın…"
            )
        }
        .padding()
        .previewLayout(.sizeThatFits)
    }
}
#endif
