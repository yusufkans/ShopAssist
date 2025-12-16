//
//  ResultScreen.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import SwiftUI

struct ResultScreen: View {
    let answers: [String: QuestionsPageViewModel.UserAnswer]
    var body: some View {
        ScrollView { Text("Yanıtlar: \(answers.description)").padding() }
            .background(LinearGradient.pageBackground.ignoresSafeArea())
    }
}
