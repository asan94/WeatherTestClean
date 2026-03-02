//
//  WeatherApiPath.swift
//  WeatherTest
//
//  Created by Asan Ametov on 21.02.2026.
//

import UIKit

extension WeatherApi {
    enum Path: String {
        case weatherCurrent = "/v1/current.json"
        case weatherForecast = "/v1/forecast.json"
    }
}
