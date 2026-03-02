//
//  UIImageView+Extension.swift
//  WeatherTest
//
//  Created by Asan Ametov on 22.02.2026.
//

import UIKit

extension UIImageView {
    func load(urlString: String) {
        guard let url = URL(string: urlString) else { return }
        let task = URLSession.shared.dataTask(with: url) { [weak self] (data, response, error) in
            guard let self = self,
                  let data = data,
                  error == nil,
                  let image = UIImage(data: data) else {
                return
            }

            // Update the UI on the main thread
            DispatchQueue.main.async {
                self.image = image
            }
        }
        task.resume() // Start the data task
    }
}
