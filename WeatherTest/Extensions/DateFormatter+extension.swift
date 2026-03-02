//
//  DateFormatter+extension.swift
//  WeatherTest
//
//  Created by Asan Ametov on 22.02.2026.
//

import Foundation

extension DateFormatter {
    
    enum DateFormat:String {
        case dateShortMonthYearTime             = "yyyy-MM-dd HH:mm"
        case dateShort                          = "yyyy-MM-dd"
        case hour                               = "HH"
        case time                               = "HH:mm"
        case day                                = "ddd"
    }
    
    static func formatter(_ format:DateFormat) -> DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = format.rawValue
        return formatter
    }
    
    static func date(from string: String, format: String) -> Date? {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        return formatter.date(from: string)
    }
}

extension Date {
    func string(_ format:DateFormatter.DateFormat, timeZone: TimeZone = TimeZone.current) -> String {
        let formatter = DateFormatter.formatter(format)
        formatter.timeZone = timeZone
        return formatter.string(from: self)
    }
}

extension String {
    func date(_ format:DateFormatter.DateFormat, timeZone: TimeZone = TimeZone.current) -> Date? {
        let formatter = DateFormatter.formatter(format)
        formatter.timeZone = timeZone
        return formatter.date(from: self)
    }
}
