//
//  WeatherModels.swift
//  WeatherTest
//
//  Created by Asan Ametov on 21.02.2026.
//

import UIKit
import CoreLocation

enum Weather {
    enum Request {
        case getCurrentLocation
        case getWeather(latitude: Double, longitude: Double, days:Int? = nil)
    }
    
    enum Response {
        case error(NSError)
        case weather(CurrentWeatherResponse, ForecastResponse)
        case location(CLLocationCoordinate2D)
    }
    
    enum ViewModels {
        case error(String)
        case location(latitude: Double, longitude: Double)
        case weather(CurrentWeatherModel)
    }
    
    struct CurrentWeatherModel {
        let location: LocationViewModel
        let hourEventsTitle: String
        let hourEvents: [HourEventModel]
        let nextDays: [NextDaysModel]
    }
    
    struct LocationViewModel {
        let location: String
        let temperature: String
        let feeling:String
        let avarege: String
    }
    
    struct HourEventModel {
        enum Kind: String, Codable {
            case sunset
            case sunrise
        }
        let icon: String
        let temp:String
        let time: String
        let timeDate: Date
        let windy:String?
        let conditionText: String
        init (weather: CurrentWeatherDM) {
            icon = "https:\(weather.condition.icon)"
            temp = "\(Int(weather.tempC))°"
            conditionText = weather.condition.text
            if let windy = weather.windDir?.description {
                self.windy = "\(~CS.withGustsOfWind) \(weather.windMs) м/с"
            } else {
                self.windy = nil
            }
            timeDate = weather.timeDate ?? Date()
            if Calendar.current.compare(timeDate, to: Date(), toGranularity: .hour) == .orderedSame {
                time = ~CS.nowTitle
            } else {
                time = weather.timeDate?.string(.hour) ?? "-"
            }
        }
    }
    
    struct NextDaysModel {
        let icon: String
        let tempMin:String
        let tempMax:String
        let day: String
        let timeDate: Date
        let chanceOfPrecipitation: String?
        var startPosition: Double
        var endPosition: Double
        var showDot: Bool = false
        init (forecast: ForecastdayDM, forecastDays:[ForecastdayDM]) {
            icon = "https:\(forecast.day.condition.icon)"
            tempMax = "\(Int(forecast.day.maxtempC))°"
            tempMin = "\(Int(forecast.day.mintempC))°"
            timeDate = forecast.date.date(.dateShort) ?? Date()
            if Calendar.current.compare(timeDate, to: Date(), toGranularity: .day) == .orderedSame {
                day = "Сейчас"
                showDot = true
            } else {
                day = timeDate.formatted(.dateTime.weekday(.short).locale(Locale(identifier: "ru_RU")))
            }
            let chance = forecast.day.dailyChanceOfRain > 0 ? forecast.day.dailyChanceOfRain : forecast.day.dailyChanceOfSnow
            chanceOfPrecipitation = chance != 0 ? "\(chance) %": nil
            startPosition = 1
            endPosition = 1
            guard let globalRange = globalRange(for: forecastDays) else {
                return
            }
            let pos = positions(for: forecast, globalMin: globalRange.min, globalMax: globalRange.max)
            startPosition = pos.start
            endPosition = pos.end
        }
        
        func globalRange(for days: [ForecastdayDM]) -> (min: Double, max: Double)? {
            guard let first = days.first else { return nil }
            var globalMin = first.day.mintempC
            var globalMax = first.day.maxtempC

            for day in days {
                globalMin = min(globalMin, day.day.mintempC)
                globalMax = max(globalMax, day.day.maxtempC)
            }

            guard globalMax > globalMin else { return nil }
            return (globalMin, globalMax)
        }
        
        func positions(for day: ForecastdayDM, globalMin: Double, globalMax: Double) -> (start: CGFloat, end: CGFloat) {
            let span = globalMax - globalMin
            // нормализация в [0, 1]
            let start = (day.day.mintempC - globalMin) / span
            let end   = (day.day.maxtempC - globalMin) / span

            // защита от выхода за пределы
            return (
                start: CGFloat(max(0, min(1, start))),
                end:   CGFloat(max(0, min(1, end)))
            )
        }
    }
}
