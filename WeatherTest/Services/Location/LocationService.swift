//
//  LocationService.swift
//  WeatherTest
//
//  Created by Asan Ametov on 21.02.2026.
//

import CoreLocation

final class LocationService: NSObject {
    private let manager = CLLocationManager()
    private var completion: ((Result<CLLocation, Error>) -> Void)?
    private var didRequestLocation = false

    enum LocationError: LocalizedError {
        case servicesDisabled
        case permissionDenied
        case unableToGetLocation

        var errorDescription: String? {
            switch self {
            case .servicesDisabled: return "Службы геолокации отключены."
            case .permissionDenied: return "Нет разрешения на доступ к геолокации."
            case .unableToGetLocation: return "Не удалось получить геопозицию."
            }
        }
    }

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyHundredMeters
    }

    /// Запрашивает текущую геопозицию (при необходимости сначала запрашивает разрешение).
    func requestCurrentLocation(completion: @escaping (Result<CLLocation, Error>) -> Void) {
        self.completion = completion
        guard CLLocationManager.locationServicesEnabled() else {
            self.finish(.failure(LocationError.servicesDisabled))
            return
        }
        
        let status = self.manager.authorizationStatus
        
        switch status {
        case .notDetermined:
            self.didRequestLocation = true
            self.manager.requestWhenInUseAuthorization()
        case .authorizedWhenInUse, .authorizedAlways:
            self.didRequestLocation = true
            self.manager.requestLocation()
            
        case .denied, .restricted:
            self.finish(.failure(LocationError.permissionDenied))
            
        @unknown default:
            self.finish(.failure(LocationError.permissionDenied))
        }
    }

    private func finish(_ result: Result<CLLocation, Error>) {
        let callback = completion
        completion = nil
        didRequestLocation = false
        callback?(result)
    }
}

extension LocationService: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        guard didRequestLocation else { return }

        let status = manager.authorizationStatus
        switch status {
        case .authorizedWhenInUse, .authorizedAlways:
            manager.requestLocation()
        case .denied, .restricted:
            finish(.failure(LocationError.permissionDenied))
        case .notDetermined:
            break
        @unknown default:
            finish(.failure(LocationError.permissionDenied))
        }
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        if let loc = locations.last {
            finish(.success(loc))
        } else {
            finish(.failure(LocationError.unableToGetLocation))
        }
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        finish(.failure(error))
    }
}
