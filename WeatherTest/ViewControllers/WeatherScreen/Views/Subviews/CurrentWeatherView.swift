//
//  CurrentWeatherView.swift
//  WeatherTest
//
//  Created by Asan Ametov on 21.02.2026.
//

import UIKit

class CurrentWeatherView: UIView {
    
    lazy var locationLbl: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        label.textColor = .white
        label.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        addSubview(label)
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: self.topAnchor, constant: 30),
            label.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            label.leadingAnchor.constraint(greaterThanOrEqualTo: self.leadingAnchor, constant: 20)
        ])
        return label
    }()
    
    lazy var tempLbl: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        label.textColor = .white
        label.font = UIFont.systemFont(ofSize: 32, weight: .semibold)
        addSubview(label)
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: self.locationLbl.bottomAnchor, constant: 16),
            label.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            label.leadingAnchor.constraint(greaterThanOrEqualTo: self.leadingAnchor, constant: 20)
        ])
        return label
    }()
    
    lazy var fellingLbl: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        label.textColor = .white.withAlphaComponent(0.5)
        label.font = UIFont.systemFont(ofSize: 16)
        addSubview(label)
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: self.tempLbl.bottomAnchor, constant: 16),
            label.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            label.leadingAnchor.constraint(greaterThanOrEqualTo: self.leadingAnchor, constant: 20)
        ])
        return label
    }()
    
    lazy var averageLbl: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        label.textColor = .white
        label.font = UIFont.systemFont(ofSize: 16)
        addSubview(label)
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: self.fellingLbl.bottomAnchor, constant: 16),
            label.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            label.leadingAnchor.constraint(greaterThanOrEqualTo: self.leadingAnchor, constant: 20),
            label.bottomAnchor.constraint(equalTo: self.bottomAnchor, constant: -16)
        ])
        return label
    }()

    func setupWith(model: Weather.CurrentWeatherModel) {
        self.locationLbl.text = model.location.location
        self.averageLbl.text = model.location.avarege
        self.fellingLbl.text = model.location.feeling
        self.tempLbl.text = model.location.temperature
    }
}
