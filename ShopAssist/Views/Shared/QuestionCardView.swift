//
//  QuestionCardView.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import SwiftUI

struct QuestionCardView<VM: OptionSelectable & ObservableObject>: View {
    @ObservedObject private var vm: VM
    private let question: Question
    private let layout: CardLayout

    init(question: Question, viewModel: VM, layout: CardLayout = .default) {
        self.question = question; self.layout = layout; self._vm = ObservedObject(initialValue: viewModel) }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(question.text).font(.title3.weight(.semibold)).multilineTextAlignment(.leading)
            VStack(spacing: 12) {
                if let opts = question.options {
                    ForEach(opts) { option in
                        QuestionOptionView(option: option, isSelected: vm.selected == option) { vm.select(option) }
                    }
                }
                if question.type == .open {
                    AnswerOpenEndedView(text: Binding(get: { vm.openAnswer }, set: vm.updateOpenAnswer), placeholder: "Yanıtınızı yazın …")
                }
            }
        }.modifier(CardStyle(layout: layout))
    }
}

// MARK: - Preview (Debug only)
#if DEBUG
struct QuestionCardView_Previews: PreviewProvider {
    static var question: Question {
        Question(
            id: "fuel",
            text: "Tercih ettiğiniz yakıt türü?",
            type: .single,
            options: ["Benzin", "Dizel", "Hibrit", "Elektrik"]
                       .map { AnswerOption($0) }
        )
    }
    
    static var previews: some View {
        QuestionCardView(question: question, viewModel: QuestionCardViewModel())
            .padding()
            .previewLayout(.sizeThatFits)
    }
}
#endif
