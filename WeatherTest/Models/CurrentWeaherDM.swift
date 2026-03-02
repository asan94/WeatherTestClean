//
//  CurrentDM.swift
//  WeatherTest
//
//  Created by Asan Ametov on 21.02.2026.
//

import Foundation

struct CurrentWeatherResponse: Codable {
    let location: Location
    let current: CurrentWeatherDM
}

struct CurrentWeatherDM: Codable {
    let gustMph, gustKph, precipIn, precipMm: Double
    let cloud: Int
    let dewpointC: Double
    let lastUpdatedEpoch: Int?
    let dewpointF, feelslikeC: Double
    let isDay: Int
    let visMiles: Double
    let pressureIn: Double
    let visKM: Double
    let windDir: WindDirection?
    let windDegree: Int
    let tempC: Double
    let humidity: Int
    let windchillF, windMph: Double
    let condition: ConditionDM
    let pressureMB: Double
    let windKph: Double
    let lastUpdated: String?
    let windchillC, uv, heatindexF: Double
    let heatindexC: Double
    let timeEpoch: Int?
    let snowCM: Double?
    let time: String?
    let willItRain, willItSnow, chanceOfRain, chanceOfSnow: Int?

    enum CodingKeys: String, CodingKey {
        case gustMph = "gust_mph"
        case gustKph = "gust_kph"
        case precipIn = "precip_in"
        case precipMm = "precip_mm"
        case cloud
        case dewpointC = "dewpoint_c"
        case lastUpdatedEpoch = "last_updated_epoch"
        case dewpointF = "dewpoint_f"
        case feelslikeC = "feelslike_c"
        case isDay = "is_day"
        case visMiles = "vis_miles"
        case pressureIn = "pressure_in"
        case visKM = "vis_km"
        case windDir = "wind_dir"
        case windDegree = "wind_degree"
        case humidity
        case windchillF = "windchill_f"
        case windMph = "wind_mph"
        case condition
        case pressureMB = "pressure_mb"
        case windKph = "wind_kph"
        case lastUpdated = "last_updated"
        case windchillC = "windchill_c"
        case tempC = "temp_c"
        case uv
        case heatindexF = "heatindex_f"
        case heatindexC = "heatindex_c"
        case chanceOfSnow = "chance_of_snow"
        case timeEpoch = "time_epoch"
        case snowCM = "snow_cm"
        case chanceOfRain = "chance_of_rain"
        case willItSnow = "will_it_snow"
        case time
        case willItRain = "will_it_rain"
    }
    
    var timeDate: Date? {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm"
        return formatter.date(from: time ?? "")
    }
    
    var windMs: String {
        return String(format: "%.1f", windMph)
    }
    enum WindDirection: String, CaseIterable, Codable {
        case n = "N"
        case nne = "NNE"
        case ne = "NE"
        case ene = "ENE"
        case e = "E"
        case ese = "ESE"
        case se = "SE"
        case sse = "SSE"
        case s = "S"
        case ssw = "SSW"
        case sw = "SW"
        case wsw = "WSW"
        case w = "W"
        case wnw = "WNW"
        case nw = "NW"
        case nnw = "NNW"
        
        // Описание на русском
        var description: String {
            switch self {
            case .n: return "северный"
            case .nne: return "северо-северо-восточный"
            case .ne: return "северо-восточный"
            case .ene: return "восточно-северо-восточный"
            case .e: return "востоный"
            case .ese: return "восточно-южно-восточный"
            case .se: return "юго-восточный"
            case .sse: return "южно-юго-восточный"
            case .s: return "южный"
            case .ssw: return "южно-юго-западный"
            case .sw: return "юго-западный"
            case .wsw: return "западно-юго-западный"
            case .w: return "западный"
            case .wnw: return "западно-северо-западный"
            case .nw: return "северо-западный"
            case .nnw: return "северо-северо-западный"
            }
        }
    }
}


