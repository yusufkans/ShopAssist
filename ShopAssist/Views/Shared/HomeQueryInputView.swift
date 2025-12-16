//
//  HomeQueryInputView.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import SwiftUI

// MARK: - Colorful Input Field for Home Page
public struct HomeQueryInputView: View {
    @Binding var text: String

    private enum Constants {
        static let cornerRadius: CGFloat = 20
        static let borderWidth: CGFloat  = 2
        static let height: CGFloat       = 50
    }

    public var body: some View {
        TextField("Özel bir ürün mü arıyorsunuz?", text: $text)
            .padding(.horizontal, 18)
            .frame(height: Constants.height)
            .background(
                RoundedRectangle(cornerRadius: Constants.cornerRadius, style: .continuous)
                    .fill(Color(cgColor: CGColor(red: 78, green: 179, blue: 186, alpha: 0.9)))
            )
            .overlay(
                RoundedRectangle(cornerRadius: Constants.cornerRadius, style: .continuous)
                    .stroke(Color.gray, lineWidth: Constants.borderWidth)
            )
            .clipShape(RoundedRectangle(cornerRadius: Constants.cornerRadius, style: .continuous))
    }
}
