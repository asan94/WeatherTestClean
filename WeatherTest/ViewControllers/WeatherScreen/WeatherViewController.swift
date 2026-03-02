//
//  WeatherViewController.swift
//  WeatherTest
//
//  Created by Asan Ametov on 21.02.2026.
//

import UIKit

protocol WeatherDisplayLogic: AnyObject {
    func display(viewModel: Weather.ViewModels)
}

class WeatherViewController: UIViewController, WeatherDisplayLogic {

    var interactor: WeatherBusinessLogic?
    var weather: Weather.CurrentWeatherModel?
    var currentLocation: (Double, Double) = (55.7558, 37.6173)
    var theview: WeatherViewProtocol {
        return self.view as! WeatherViewProtocol
    }
    
    convenience init(){
        self.init(nibName: nil, bundle: nil)
        setup()
    }
    
    override func loadView() {
        super.loadView()
        self.view = WeatherView()
    }
    
    func setup() {
        let viewController = self
        let interactor = WeatherInteractor()
        let presenter = WeatherPresenter()
        viewController.interactor = interactor
        interactor.presenter = presenter
        presenter.viewController = viewController
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //change backgroud by TimeOfDay
        self.theview.updateGradient()
        self.theview.hourView.collectionView.delegate = self
        self.theview.hourView.collectionView.dataSource = self
        self.interactor?.perform(request: .getCurrentLocation)
    }

    func loadWeather() {
        DispatchQueue.main.async {
            self.theview.loader.startAnimating()
        }
        self.interactor?.perform(request: .getWeather(latitude: currentLocation.0, longitude: currentLocation.1, days: 3))
    }
    
    func display(viewModel: Weather.ViewModels) {
        switch viewModel {
        case .location(let latitude, let longitude):
            currentLocation = (latitude, longitude)
            loadWeather()
        case .weather(let weather):
            theview.currenWeatherView.setupWith(model: weather)
            self.weather = weather
            theview.loader.stopAnimating()
            theview.hourView.titleLabel.text = weather.hourEventsTitle
            theview.hourView.isHidden = false
            theview.hourView.collectionView.reloadData()
            theview.nextDaysView.titleLabel.text = ~CS.weatherForecast3Days
            theview.nextDaysView.setupWith(model: weather.nextDays)
        case .error(let error):
            theview.loader.stopAnimating()
            theview.placeholderView.delegate = self
            theview.placeholderView.setImageWithTitle(image: .cloudPlaceholder, text: ~CS.error, subtitle: ~CS.somethingWentWrong, buttonTitle: ~CS.tryAgain)
        }
    }
    
}
extension WeatherViewController: PlaceholderViewDelegate {
    func didTapButton() {
        self.theview.placeholderView.isHidden = true
        self.loadWeather()
    }
}
extension WeatherViewController: UICollectionViewDelegate, UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.weather?.hourEvents.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let hour = weather?.hourEvents[indexPath.row] else {
            return UICollectionViewCell()
        }
        let cell: HourEventCell = collectionView.dequeue(for: indexPath)
        cell.setupWith(model: hour)
        return cell
    }
}
