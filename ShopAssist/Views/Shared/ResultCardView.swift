//
//  ResultCardView.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import SwiftUI

// MARK: - Result Card
public struct ResultCardView: View {
    private let title: String
    private let message: String
    private let imageURL: URL?
    private let layout: CardLayout

    init(title: String,
         message: String,
         imageURL: URL?,
         layout: CardLayout = .default) {
        self.title   = title
        self.message = message
        self.imageURL = imageURL
        self.layout  = layout
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(title)
                .font(.title3.weight(.semibold))
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)

            RemoteAsyncImage(url: imageURL, contentMode: .fill) {
                Color.gray.opacity(0.15)
            }
            .frame(maxWidth: .infinity)
            .aspectRatio(16/9, contentMode: .fit)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

            Text(message)
                .font(.body)
                .fixedSize(horizontal: false, vertical: true)
        }
        .modifier(CardStyle(layout: layout))
    }
}

// MARK: - Preview (Debug only)
#if DEBUG
struct ResultCardView_Previews: PreviewProvider {
    static var previews: some View {
        ZStack {
            Color.cyan.opacity(0.3).ignoresSafeArea()
            ResultCardView(
                title: "Tebrikler! Doğru cevabı seçtiniz",
                message: "SwiftUI'da @StateObject'i sadece ilk oluşturulduğu view içinde tanımlayın.",
                imageURL: URL(string: "https://picsum.photos/600/400")
            )
        }
        .previewLayout(.sizeThatFits)
    }
}
#endif
