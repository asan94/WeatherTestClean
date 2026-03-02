//
//  UIImage+extension.swift
//  WeatherTest
//
//  Created by Asan Ametov on 23.02.2026.
//

import UIKit

extension UIImage {
    
    enum ImageAlias:String, CaseIterable {
        case cloudPlaceholder
        case calendar
    }
    
    convenience init?(_ alias:ImageAlias){
        self.init(named:alias.rawValue)
    }
    
    class func alias(_ alias:ImageAlias) -> UIImage {
        return UIImage(alias) ?? UIImage()
    }
}
