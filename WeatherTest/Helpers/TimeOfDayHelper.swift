//
//  TimeOfDayHelper.swift
//  WeatherTest
//
//  Created by Asan Ametov on 23.02.2026.
//

import UIKit

enum TimeOfDay {
    case night, morning, day, evening
    
    var colors: [CGColor] {
        switch self {
        case .night:
            // Тёмно-фиолетовое ночное небо со звёздами
            return [
                UIColor(red: 0.03, green: 0.06, blue: 0.20, alpha: 1).cgColor, // #081036
                UIColor(red: 0.09, green: 0.05, blue: 0.27, alpha: 1).cgColor  // #171043
            ]
        case .morning:
            // Мягкий розово-голубой рассвет
            return [
                UIColor(red: 1.00, green: 0.78, blue: 0.62, alpha: 1).cgColor, // #FFC7A0
                UIColor(red: 0.71, green: 0.85, blue: 1.00, alpha: 1).cgColor  // #B5D9FF
            ]
        case .day:
            // Чистое дневное небо
            return [
                UIColor(red: 0.38, green: 0.70, blue: 1.00, alpha: 1).cgColor, // #61B3FF
                UIColor(red: 0.09, green: 0.49, blue: 0.98, alpha: 1).cgColor  // #187DFA
            ]
        case .evening:
            // Тёплый закат: оранжевый → фиолетовый
            return [
                UIColor(red: 1.00, green: 0.64, blue: 0.38, alpha: 1).cgColor, // #FFA466
                UIColor(red: 0.59, green: 0.32, blue: 0.67, alpha: 1).cgColor  // #9652AB
            ]
        }
    }
    
    static var current: TimeOfDay {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 0..<6, 21...23: return .night
        case 6..<9: return .morning
        case 9..<17: return .day
        default: return .evening
        }
    }
}
