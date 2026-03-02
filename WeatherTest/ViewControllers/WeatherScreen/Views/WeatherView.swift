//
//  WeatherView.swift
//  WeatherTest
//
//  Created by Asan Ametov on 21.02.2026.
//

import UIKit

protocol WeatherViewProtocol: AnyObject {
    var currenWeatherView: CurrentWeatherView { get }
    var loader: CloudLoaderView { get }
    var hourView: HourBlockView { get }
    var placeholderView: PlaceholderView { get }
    var nextDaysView: NextDaysView { get }
    func updateGradient()
}

class WeatherView: GradientView, WeatherViewProtocol {
    
    lazy var scrollView: UIScrollView = {
        let view = UIScrollView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.contentInsetAdjustmentBehavior = .never
        view.isScrollEnabled = true
        view.showsVerticalScrollIndicator = true
        view.showsHorizontalScrollIndicator = false
        view.bounces = false
        view.keyboardDismissMode = .onDrag
        self.addSubview(view)
        NSLayoutConstraint.activate([
            view.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            view.trailingAnchor.constraint(equalTo: self.trailingAnchor),
            view.widthAnchor.constraint(equalToConstant: UIScreen.main.bounds.width),
            view.topAnchor.constraint(equalTo: self.topAnchor),
            view.bottomAnchor.constraint(equalTo: self.bottomAnchor, constant: 0)
        ])
        return view
    }()
    
    lazy var currenWeatherView: CurrentWeatherView = {
        let view = CurrentWeatherView()
        view.translatesAutoresizingMaskIntoConstraints = false
        
        scrollView.addSubview(view)
        NSLayoutConstraint.activate([
            view.topAnchor.constraint(equalTo: scrollView.safeAreaLayoutGuide.topAnchor, constant: 16),
            view.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            view.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            view.centerXAnchor.constraint(equalTo: scrollView.centerXAnchor)
        ])
        return view
    }()
    
    lazy var loader: CloudLoaderView = {
        let view = CloudLoaderView(frame: UIScreen.main.bounds)
        view.translatesAutoresizingMaskIntoConstraints = false
        
        scrollView.addSubview(view)
        NSLayoutConstraint.activate([
            view.widthAnchor.constraint(equalToConstant: 200),
            view.heightAnchor.constraint(equalToConstant: 150),
            view.centerXAnchor.constraint(equalTo: scrollView.centerXAnchor),
            view.centerYAnchor.constraint(equalTo: scrollView.centerYAnchor),
        ])
        return view
    }()
    
    lazy var hourView: HourBlockView = {
        let view = HourBlockView()
        view.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(view)
        view.isHidden = true
        NSLayoutConstraint.activate([
            view.topAnchor.constraint(equalTo: self.currenWeatherView.bottomAnchor, constant: 16),
            view.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            view.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            view.centerXAnchor.constraint(equalTo: scrollView.centerXAnchor)
        ])
        return view
    }()
    
    lazy var placeholderView: PlaceholderView = {
        let view = PlaceholderView()
        view.translatesAutoresizingMaskIntoConstraints = false
        addSubview(view)
        NSLayoutConstraint.activate([
            view.topAnchor.constraint(equalTo: self.topAnchor),
            view.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            view.trailingAnchor.constraint(equalTo: self.trailingAnchor),
            view.bottomAnchor.constraint(equalTo: self.bottomAnchor)
        ])
        return view
    }()
    
    lazy var nextDaysView: NextDaysView = {
        let view = NextDaysView(frame: .zero)
        view.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(view)
        NSLayoutConstraint.activate([
            view.topAnchor.constraint(equalTo: self.hourView.bottomAnchor, constant: 16),
            view.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            view.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            view.centerXAnchor.constraint(equalTo: scrollView.centerXAnchor),
        ])
        return view
    }()
    
    override func updateGradient() {
        super.updateGradient()
    }
    
    override func didMoveToWindow() {
        super.didMoveToWindow()
        _ = nextDaysView
    }
}
