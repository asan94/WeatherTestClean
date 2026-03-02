//
//  ForecastDM.swift
//  WeatherTest
//
//  Created by Asan Ametov on 21.02.2026.
//

import Foundation

struct ForecastResponse: Codable {
    let location: Location
    let current: CurrentWeatherDM
    let forecast: ForecastDM
}

struct ForecastDM: Codable {
    let forecastday: [ForecastdayDM]
}
