//
//  SearchCategory.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import Foundation

/// Domain object representing a high‑level search category on the home page.
public struct SearchCategory: Identifiable, Hashable {
    public let id: UUID
    public let name: String

    public init(_ name: String, id: UUID = UUID()) {
        self.id   = id
        self.name = name
    }
}
