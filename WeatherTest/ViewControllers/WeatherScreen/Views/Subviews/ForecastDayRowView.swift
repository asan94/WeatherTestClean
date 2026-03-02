//
//  ForecastDayRowView.swift
//  WeatherTest
//
//  Created by Asan Ametov on 24.02.2026.
//

import UIKit

class ForecastDayRowView: UIView {
    
    private lazy var dayLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 17, weight: .regular)
        label.textColor = .white
        self.addSubview(label)
        return label
    }()
    
    private lazy var iconView: UIImageView = {
        let view = UIImageView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.contentMode = .scaleAspectFit
        self.addSubview(view)
        return view
    }()
    
    private lazy var precipLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 13, weight: .semibold)
        label.textColor = .systemTeal
        self.addSubview(label)
        return label
    }()

    lazy var containerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(view)
        return view
    }()
    
    private lazy var minLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 17, weight: .regular)
        label.textColor = .white.withAlphaComponent(0.7)
        label.textAlignment = .right
        containerView.addSubview(label)
        return label
    }()
    
    private lazy var maxLabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 17, weight: .regular)
        label.textColor = .white.withAlphaComponent(0.7)
        label.textAlignment = .right
        containerView.addSubview(label)
        return label
    }()
    
    private lazy var sliderView: SliderRangeView = {
        let view = SliderRangeView()
        view.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(view)
        return view
    }()
    
    lazy var deviderView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .white.withAlphaComponent(0.3)
        self.addSubview(view)
        NSLayoutConstraint.activate([
            view.topAnchor.constraint(equalTo: topAnchor),
            view.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12),
            view.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12),
            view.heightAnchor.constraint(equalToConstant: 1)
        ])
        return view
    }()
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        translatesAutoresizingMaskIntoConstraints = false
        heightAnchor.constraint(equalToConstant: 60).isActive = true
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupLayout()
    }
    
    private func setupLayout() {
        NSLayoutConstraint.activate([
            // Левая часть
            dayLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            dayLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            
            iconView.topAnchor.constraint(equalTo: topAnchor, constant: 8),
            iconView.widthAnchor.constraint(equalToConstant: 24),
            iconView.heightAnchor.constraint(equalToConstant: 24),
            
            precipLabel.topAnchor.constraint(equalTo: iconView.bottomAnchor, constant: 2),
            precipLabel.centerXAnchor.constraint(equalTo: iconView.centerXAnchor),
            iconView.trailingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: -30),
            containerView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            containerView.topAnchor.constraint(equalTo: topAnchor),
            containerView.bottomAnchor.constraint(equalTo: bottomAnchor),
            containerView.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.5),

            maxLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -8),
            maxLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            
            sliderView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -40),
            sliderView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            sliderView.heightAnchor.constraint(equalToConstant: 10),
            sliderView.widthAnchor.constraint(equalToConstant: 130),
            
            minLabel.trailingAnchor.constraint(equalTo: sliderView.leadingAnchor, constant: -8),
            minLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
        ])
    }
    
    func configure(with model: Weather.NextDaysModel) {
        dayLabel.text = model.day
        iconView.load(urlString: model.icon)
        precipLabel.text = model.chanceOfPrecipitation 
        minLabel.text = model.tempMin
        maxLabel.text = model.tempMax
        
        layoutIfNeeded()
        sliderView.startPosition = model.startPosition
        sliderView.endPosition = model.endPosition
        sliderView.showKnob = model.showDot
    }
    
    override func didMoveToWindow() {
        super.didMoveToWindow()
        _ = deviderView
    }
}
