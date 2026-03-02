//
//  WeatherInteractor.swift
//  WeatherTest
//
//  Created by Asan Ametov on 21.02.2026.
//

import Foundation
import CoreLocation

protocol WeatherBusinessLogic {
    func perform(request: Weather.Request)
}

class WeatherInteractor: WeatherBusinessLogic {
    let defaultMoskowCoordinates: CLLocationCoordinate2D = CLLocationCoordinate2D(latitude: 55.7558, longitude: 37.6173)
    var presenter: WeatherPresentationLogic?
    let service = LocationService()

    func perform(request: Weather.Request) {
        switch request {
        case .getWeather(let latitude, let longitude, let day):
            let group = DispatchGroup()
            var weather: (CurrentWeatherResponse?, ForecastResponse?) = (nil, nil)
            var errors: NSError?
            let api = WeatherApi(responseQueue: .main)
            group.enter()
            api.getCurrentWeather(latitude: latitude, longitude: longitude) { results in
                switch results {
                case .success(let currentWeather):
                    weather.0 = currentWeather
                case .failure(let error):
                    errors = error as NSError
                }
                group.leave()
            }
            group.enter()
            api.getForecastWeather(latitude: latitude, longitude: longitude, days: day) { results in
                switch results {
                case .success(let currentWeather):
                    weather.1 = currentWeather
                case .failure(let error):
                    errors = error as NSError
                }
                group.leave()
            }
            
            group.notify(queue: .main) {
                if let current = weather.0, let forecast = weather.1 {
                    self.presenter?.present(response: .weather(current, forecast))
                } else if let errors = errors {
                    self.presenter?.present(response: .error(errors))
                }
            }
        case .getCurrentLocation:
            DispatchQueue.global().async {
                self.service.requestCurrentLocation { result in
                    switch result {
                    case .success(let location):
                        self.presenter?.present(response: .location(location.coordinate))
                    case .failure(let error):
                        self.presenter?.present(response: .location(self.defaultMoskowCoordinates))
                    }
                }
            }

        }
    }
    
}

