//
//  GradientView.swift
//  WeatherTest
//
//  Created by Asan Ametov on 23.02.2026.
//

import UIKit

class GradientView: UIView {

    private var gradientLayer: CAGradientLayer!
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupGradient()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupGradient()
    }
    
    private func setupGradient() {
        gradientLayer = CAGradientLayer()
        layer.insertSublayer(gradientLayer, at: 0)
        updateGradient()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = bounds
    }
    
    func updateGradient() {
        let timeOfDay = TimeOfDay.current
        gradientLayer.colors = timeOfDay.colors
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 1.0) // низ
        gradientLayer.endPoint   = CGPoint(x: 0.5, y: 0.0) // верх
    }
}
