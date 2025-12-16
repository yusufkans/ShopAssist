//
//  ShopAssistApp.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import SwiftUI

@main
struct ShopAssistApp: App {
    private let container = AppContainer()

    var body: some Scene {
        WindowGroup {
            HomePageView(viewModel: container.makeHomePageViewModel())
        }
    }
}
