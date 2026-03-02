//
//  ForecastdayDM.swift
//  WeatherTest
//
//  Created by Asan Ametov on 21.02.2026.
//

import Foundation

struct ForecastdayDM: Codable {
    let date: String
    let dateEpoch: Int
    let day: DayDM
    let astro: AstroDM
    let hour: [CurrentWeatherDM]

    enum CodingKeys: String, CodingKey {
        case date
        case dateEpoch = "date_epoch"
        case day, astro, hour
    }
}

extension ForecastdayDM {
    func getDate() -> Date {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.date(from: date) ?? Date()
    }
}
