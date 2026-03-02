//
//  WeatherPresenter.swift
//  WeatherTest
//
//  Created by Asan Ametov on 21.02.2026.
//

import UIKit
import CoreLocation

protocol WeatherPresentationLogic {
    func present(response: Weather.Response)
}

class WeatherPresenter: WeatherPresentationLogic {
    weak var viewController: WeatherDisplayLogic?
    
    func present(response: Weather.Response) {
        switch response {
        case .error(let error):
            self.viewController?.display(viewModel: .error(error.localizedDescription))
        case .weather(let current,let forecast):
            let model = getWeatherModel(weather: current, forecast: forecast)
            self.viewController?.display(viewModel: .weather(model))
        case .location(let location):
            self.viewController?.display(viewModel: .location(latitude: location.latitude, longitude: location.longitude))
        }
    }
    
    func getWeatherModel(weather: CurrentWeatherResponse, forecast: ForecastResponse) -> Weather.CurrentWeatherModel {
        let currentTemp = "\(Int(weather.current.tempC))°"
        let feeling = "\(~CS.itFeelingLike) \(Int(weather.current.feelslikeC))°"
        var avarege = ""
        if let today = forecast.forecast.forecastday.first(where: {$0.getDate().isToday()}) {
            avarege = "\(~CS.maxShort) \(Int(today.day.maxtempC))°, \(~CS.minShort) \(Int(today.day.mintempC))°"
        }
        let locationModel = Weather.LocationViewModel(location: weather.location.name, temperature: currentTemp, feeling: feeling, avarege: avarege)
        let calendar = Calendar.current
        let nowDate = Date()
        let days = forecast.forecast.forecastday.filter({$0.date.date(.dateShort)?.isToday() ?? false || $0.date.date(.dateShort)?.isTommorow() ?? false })
            
        let eventsHours = days.flatMap{ $0.hour }.map{ Weather.HourEventModel(weather: $0) }.filter { weather in
            let date = weather.timeDate
            return calendar.compare(date, to: nowDate, toGranularity: .hour) != .orderedAscending
        }
        
        let firstCondition = eventsHours.first
        let nextCondition = eventsHours.first {$0.conditionText != firstCondition?.conditionText}
        var title: String
        if let firstCondition = firstCondition {
            title = "\(firstCondition.conditionText) \(~CS.near) \(nextCondition?.timeDate.string(.time) ?? ""). \(firstCondition.windy ?? "")"
        } else {
            title = firstCondition?.conditionText ?? ""
        }
        
        let allDays = forecast.forecast.forecastday
        let daysModel = allDays.map({Weather.NextDaysModel(forecast: $0, forecastDays: allDays)})
        let weather = Weather.CurrentWeatherModel(location: locationModel, hourEventsTitle: title, hourEvents: eventsHours, nextDays: daysModel)
        return weather
    }
}
