//
//  WeatherApi.swift
//  WeatherTest
//
//  Created by Asan Ametov on 21.02.2026.
//

import UIKit

class WeatherApi: BaseApi {
    
    var responseQueue:DispatchQueue?
    let apiKey = "fa8b3df74d4042b9aa7135114252304"

    convenience init(responseQueue:DispatchQueue?){
        self.init()
        self.responseQueue = responseQueue
    }
    
    private func request(path:Path, id:String? = nil, method:HTTPMethod, queryItems:[URLQueryItem]? = nil) -> URLRequest? {
        let path = stringFor(path: path, id: id)
        return super.request(for: path, method: method, body: nil, queryItems: queryItems) as URLRequest?
    }
    
    //Add when we user id parametr
    private func stringFor(path:Path, id:String? = nil) -> String {
        let idmask = "{ID}"
        if let id = id {
            if path.rawValue.contains(idmask) { return path.rawValue.replacingOccurrences(of:idmask, with: id)}
            else { return (path.rawValue + "/" + id) }
        } else { return path.rawValue }
    }
    
    //Use callbacks
    func getCurrentWeather(latitude: Double, longitude: Double, completion: @escaping (NetworkResult<CurrentWeatherResponse>) -> Void) {
        var query:[URLQueryItem] = [URLQueryItem(name: "key", value: apiKey), URLQueryItem(name: "lang", value: "ru")]
        query.append(URLQueryItem(name: "q", value: "\(latitude),\(longitude)"))
        guard let request = self.request(path: .weatherCurrent, method: .GET, queryItems: query) else { return }
        self.perform(request) { result in
            switch result {
            case .success(let data):
                completion(data.decodeResult())
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    func getForecastWeather(latitude: Double, longitude: Double, days:Int? = 3, completion: @escaping (NetworkResult<ForecastResponse>) -> Void) {
        var query:[URLQueryItem] = [URLQueryItem(name: "key", value: apiKey), URLQueryItem(name: "lang", value: "ru")]
        query.append(URLQueryItem(name: "q", value: "\(latitude),\(longitude)"))
        query.append(URLQueryItem(name: "days", value: "\(days ?? 3)"))

        guard let request = self.request(path: .weatherForecast, method: .GET, queryItems: query) else { return }
        self.perform(request) { result in
            switch result {
            case .success(let data):
                completion(data.decodeResult())
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    //use async await
    func getForecastWeather(latitude: Double, longitude: Double, day: Int? = 3) async -> NetworkResult<CurrentWeatherResponse> {
        var query:[URLQueryItem] = [URLQueryItem(name: "key", value: apiKey),  URLQueryItem(name: "lang", value: "ru")]
        query.append(URLQueryItem(name: "q", value: "\(latitude),\(longitude)"))
        query.append(URLQueryItem(name: "days", value: "\(day ?? 3)"))

        guard let request = self.request(path: .weatherCurrent, method: .GET, queryItems: query) else { return .failure(URLError(.badURL)) }
        return await self.perform(request, decodeType: CurrentWeatherResponse.self)
    }
    
    func getCurrentWeatherCuncurrancy(latitude: Double, longitude: Double) async -> NetworkResult<CurrentWeatherResponse> {
        var query:[URLQueryItem] = [URLQueryItem(name: "key", value: apiKey)]
        query.append(URLQueryItem(name: "q", value: "\(latitude),\(longitude)"))
        guard let request = self.request(path: .weatherCurrent, method: .GET, queryItems: query) else { return .failure(URLError(.badURL)) }
        return await self.perform(request, decodeType: CurrentWeatherResponse.self)
    }
}

