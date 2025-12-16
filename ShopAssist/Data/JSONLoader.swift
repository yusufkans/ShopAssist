//
//  JSONLoader.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import Foundation

public enum JSONLoader {
    /// Loads and decodes a JSON file bundled with the app.
    public static func load<T: Decodable>(_ filename: String, bundle: Bundle = .main, decoder: JSONDecoder = .init()) throws -> T {
        guard let url = bundle.url(forResource: filename, withExtension: "json") else {
            throw URLError(.fileDoesNotExist)
        }
        let data = try Data(contentsOf: url)
        return try decoder.decode(T.self, from: data)
    }
}
