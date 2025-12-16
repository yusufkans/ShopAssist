//
//  QuestionsPageView.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import SwiftUI

// MARK: - Questions Page View
public struct QuestionsPageView: View {
    @StateObject private var vm: QuestionsPageViewModel

    public init(viewModel: QuestionsPageViewModel) { _vm = StateObject(wrappedValue: viewModel) }

    public var body: some View {
        VStack(spacing: 24) {
            ProgressView(value: Double(vm.currentIndex + 1), total: Double(vm.questions.count))
                .accentColor(.accentColor)
                .padding(.horizontal)
            
            QuestionCardView(question: vm.questions[vm.currentIndex], viewModel: vm.currentCardVM)

            Button(action: vm.goToNext) {
                Text(vm.currentIndex == vm.questions.endIndex - 1 ? "Tamamla" : "Sonraki")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(PrimaryActionButtonStyle())
            .disabled(!vm.canProceed)
            .padding(.horizontal)

            Spacer()
        }
        .padding(.top)
        .background(LinearGradient.pageBackground.ignoresSafeArea())
        .fullScreenCover(isPresented: $vm.finished) {
            ResultScreen(answers: vm.answers)
        }
    }
}

#if DEBUG
struct QuestionsPageView_Previews: PreviewProvider {
    static var sampleJSON: String = """
    {
      "questions": [
        { "id": "budget", "text": "Bütçeniz nedir?", "type": "single", "options": ["< 500.000 ₺", "500.000 ₺ - 1.000.000 ₺", "> 1.000.000 ₺"] },
        { "id": "fuel", "text": "Tercih ettiğiniz yakıt türü?", "type": "single", "options": ["Benzin", "Dizel", "Hibrit", "Elektrik"] },
        { "id": "extras", "text": "Eklemek istediğiniz özellikler?", "type": "open" }
      ]
    }
    """

    static func previewQuestions() -> [Question] {
        let data = sampleJSON.data(using: .utf8)!
        return try! JSONDecoder().decode(Questionnaire.self, from: data).questions
    }

    static var previews: some View {
        QuestionsPageView(viewModel: QuestionsPageViewModel(questions: previewQuestions()))
    }
}
#endif
