//
//  ContentView.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import SwiftUI

// MARK: - Home Page View
public struct HomePageView: View {
    @ObservedObject private var viewModel: HomePageViewModel
    @State private var isQuestionsPresented: Bool = false
    @State private var questionsViewModel: QuestionsPageViewModel?
    @State private var loadError: String?
    
    private enum Constants {
        static let horizontalPadding: CGFloat = 20
        static let chipSpacing: CGFloat = 12
    }

    public init(viewModel: HomePageViewModel) {
        self._viewModel = ObservedObject(initialValue: viewModel)
    }

    public var body: some View {
        ZStack {
            LinearGradient.pageBackground.ignoresSafeArea()
            VStack(spacing: 32) {
                // Title
                Text("Uzman'a Sor!")
                    .font(.system(size: 42, weight: .heavy))
                    .foregroundStyle(.black)
                    .multilineTextAlignment(.center)
                    .padding(.top, 40)
                
                Text("Ne satın almak istiyorsunuz?")
                    .font(.title3.weight(.semibold))
                    .multilineTextAlignment(.center)
                
                // Horizontal selectable chips
                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHStack(spacing: Constants.chipSpacing) {
                        ForEach(viewModel.categories) { cat in
                            SearchChipView(category: cat,
                                           isSelected: viewModel.selectedCategory == cat) {
                                viewModel.select(cat)
                            }
                        }
                    }
                    .padding(.horizontal, Constants.horizontalPadding)
                    .padding(.vertical, 8) // give chips breathing room to avoid clipping
                }
                .padding(.top, 72)
                
                VStack(spacing: 128) {
                    // Custom query text field
                    HomeQueryInputView(text: $viewModel.customQuery)
                        .padding(.horizontal, Constants.horizontalPadding)
                    
                    // Start button
                    Button {
                        do {
                            questionsViewModel = try viewModel.loadQuestionsPageViewModel()
                            isQuestionsPresented = true
                        } catch {
                            loadError = "Sorular yüklenemedi. Lütfen tekrar deneyin. (\(error.localizedDescription))"
                        }
                    } label: {
                        Text("HEMEN BAŞLA")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(PrimaryActionButtonStyle())
                    .padding(.horizontal)
                }
                
                Spacer()
            }
            .padding(.top, 40)
        }
        .sheet(isPresented: $isQuestionsPresented) {
            if let vm = questionsViewModel {
                QuestionsPageView(viewModel: vm)
            }
        }
        .alert("Sorular yüklenemedi", isPresented: Binding<Bool>(
            get: { loadError != nil },
            set: { show in
                if !show { loadError = nil }
            }
        )) {
            Button("Tamam", role: .cancel) { }
        } message: {
            Text(loadError ?? "Beklenmedik bir hata oluştu.")
        }
    }
}

// MARK: - Preview (Debug only)
//#if DEBUG
//struct AnswerAll_Previews: PreviewProvider {
//    static var previews: some View {
//        Group {
//            HomePageView(viewModel: HomePageViewModel(categories: [
//                SearchCategory("Laptop"),
//                SearchCategory("Tablet"),
//                SearchCategory("Kulaklık"),
//                SearchCategory("Robot Süpürge")
//            ]))
//            .previewDisplayName("Home Page")
//
//            QuestionCardView(
//                question: "SwiftUI'da bir view oluştururken state yönetimini nasıl yaparsınız? @StateObject ve @ObservedObject farkı nedir?",
//                options: [
//                    AnswerOption("@StateObject hayat döngüsünü view'dan bağımsız korur."),
//                    AnswerOption("@ObservedObject injection ile geçirildiğinde yeniden oluşturulmaz."),
//                    AnswerOption("Combine ile uyumlu model izleme sunar.")
//                ],
//                viewModel: QuestionCardViewModel(),
//                openEndedPlaceholder: "Kendi yorumunuzu yazın…"
//            )
//            .previewDisplayName("Question Card")
//            .padding()
//
//            ResultCardView(
//                title: "Tebrikler! Doğru ürünü buldunuz",
//                message: "Bu ürün ihtiyaçlarınızı mükemmel karşılıyor.",
//                imageURL: URL(string: "https://picsum.photos/600/400")
//            )
//            .previewDisplayName("Result Card")
//            .padding()
//        }
//    }
//}
//#endif
