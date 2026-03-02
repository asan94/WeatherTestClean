//
//  Constants.swift
//  WeatherTest
//
//  Created by Asan Ametov on 24.02.2026.
//

import UIKit

struct LocalizedString: ExpressibleByStringLiteral, Equatable {

    let v: String

    init(key: String) {
        self.v = NSLocalizedString(key, comment: "")
    }
    init(localized: String) {
        self.v = localized
    }
    init(stringLiteral value:String) {
        self.init(key: value)
    }
    init(extendedGraphemeClusterLiteral value: String) {
        self.init(key: value)
    }
    init(unicodeScalarLiteral value: String) {
        self.init(key: value)
    }
}
func ==(lhs:LocalizedString, rhs:LocalizedString) -> Bool {
    return lhs.v == rhs.v
}

typealias CS = ConstantsStrings

prefix operator ~
extension ConstantsStrings {
    
    static prefix func ~(rhs:CS) -> String {
        rhs.localized
    }
    
    var localized:String {
        self.localizedString
    }
}

enum ConstantsStrings: String {
    case error                   = "Ошибка"
    case weatherForecast3Days    = "Прогноз погоды на 3 дня"
    case somethingWentWrong      = "Что-то пошло не так!"
    case tryAgain                = "Повторить"
    case itFeelingLike           = "По ощущениям как"
    case maxShort                = "Макс.:"
    case minShort                = "мин.:"
    case near                    = "около"
    case nowTitle                = "Сейчас"
    case withGustsOfWind         = "C порывами ветра до"
    var localizedString: String {
        return self.rawValue
    }
}
