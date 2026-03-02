//
//  Date+extension.swift
//  WeatherTest
//
//  Created by Asan Ametov on 21.02.2026.
//

import Foundation

extension Date {
    func isToday() -> Bool {
        let calendar = Calendar.current
        let units: Set<Calendar.Component> = [.year, .month, .day]
        let selfComponents = calendar.dateComponents(units, from: self)
        let tomorrowComponents = calendar.dateComponents(units, from:Date())
        
        return selfComponents.year == tomorrowComponents.year &&
               selfComponents.month == tomorrowComponents.month &&
               selfComponents.day == tomorrowComponents.day
    }
    
    func isTommorow() -> Bool {
        let calendar = Calendar.current
        let units: Set<Calendar.Component> = [.year, .month, .day]
        let selfComponents = calendar.dateComponents(units, from: self)
        let tomorrowComponents = calendar.dateComponents(units, from:
            calendar.date(byAdding: .day, value: 1, to: Date())!
        )
        
        return selfComponents.year == tomorrowComponents.year &&
               selfComponents.month == tomorrowComponents.month &&
               selfComponents.day == tomorrowComponents.day
    }
}
