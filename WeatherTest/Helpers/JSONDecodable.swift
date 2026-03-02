//
//  JSONDecodable.swift
//  WeatherTest
//
//  Created by Asan Ametov on 21.02.2026.
//

import Foundation

@propertyWrapper
struct JSONDecodable<T: Decodable> {
    private var storage: T?
    
    var wrappedValue: T? {
        get { storage }
        set { storage = newValue }
    }
    
    init(wrappedValue: T? = nil) {
        self.storage = wrappedValue
    }
    
    // Расширение для Data
    static func from(data: Data) -> T? {
        try? JSONDecoder().decode(T.self, from: data)
    }
}
