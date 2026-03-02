//
//  DayDM.swift
//  WeatherTest
//
//  Created by Asan Ametov on 21.02.2026.
//

import Foundation

struct DayDM: Codable {
    let maxtempC: Double
    let maxtempF: Double
    let mintempC, mintempF: Double
    let avgtempC: Double
    let avgtempF, maxwindMph: Double
    let maxwindKph: Double
    let totalprecipMm, totalprecipIn, totalsnowCM, avgvisKM, avgvisMiles: Double
    let avghumidity, dailyWillItRain, dailyChanceOfRain: Int
    let dailyWillItSnow, dailyChanceOfSnow: Int
    let condition: ConditionDM
    let uv: Double

    enum CodingKeys: String, CodingKey {
        case maxtempC = "maxtemp_c"
        case maxtempF = "maxtemp_f"
        case mintempC = "mintemp_c"
        case mintempF = "mintemp_f"
        case avgtempC = "avgtemp_c"
        case avgtempF = "avgtemp_f"
        case maxwindMph = "maxwind_mph"
        case maxwindKph = "maxwind_kph"
        case totalprecipMm = "totalprecip_mm"
        case totalprecipIn = "totalprecip_in"
        case totalsnowCM = "totalsnow_cm"
        case avgvisKM = "avgvis_km"
        case avgvisMiles = "avgvis_miles"
        case avghumidity
        case dailyWillItRain = "daily_will_it_rain"
        case dailyChanceOfRain = "daily_chance_of_rain"
        case dailyWillItSnow = "daily_will_it_snow"
        case dailyChanceOfSnow = "daily_chance_of_snow"
        case condition, uv
    }
}
