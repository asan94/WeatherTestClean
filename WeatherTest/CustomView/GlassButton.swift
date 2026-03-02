//
//  GlassButton.swift
//  WeatherTest
//
//  Created by Asan Ametov on 23.02.2026.
//

import UIKit

class GlassButton: UIButton {
    
    private let containerView = UIView()
    private let blurEffectView = UIVisualEffectView()
    
    var glassTintColor: UIColor = .systemBlue.withAlphaComponent(0.2) {
        didSet { containerView.backgroundColor = glassTintColor }
    }
    
    var titleColor: UIColor = .white {
        didSet {
            setTitleColor(titleColor, for: .normal)
            setTitleColor(titleColor, for: .selected)
        }
    }
    
    var cornerRadius: CGFloat = 16 {
        didSet {
            containerView.layer.cornerRadius = cornerRadius
            blurEffectView.layer.cornerRadius = cornerRadius
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupGlassEffect()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupGlassEffect()
    }
    
    private func setupGlassEffect() {
        translatesAutoresizingMaskIntoConstraints = false
        if #available(iOS 26.0, *) {
            var config = UIButton.Configuration.glass()
            config.baseBackgroundColor = UIColor.white.withAlphaComponent(0.5)
            config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
                var traits = incoming
                traits.font = .systemFont(ofSize: 18, weight: .regular)
                traits.foregroundColor = .white
                return traits
            }
            self.configuration = config
        } else {
            var config = UIButton.Configuration.plain()
            let extraPadding: NSDirectionalEdgeInsets = NSDirectionalEdgeInsets(top: 10, leading: 16, bottom: 10, trailing: 16)
            config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
                var traits = incoming
                traits.font = .systemFont(ofSize: 18, weight: .regular)
                traits.foregroundColor = .white
                return traits
            }
            self.configuration = config
            self.configuration?.contentInsets = extraPadding
            // Container for tint
            containerView.translatesAutoresizingMaskIntoConstraints = false
            containerView.backgroundColor = glassTintColor
            containerView.clipsToBounds = true
            containerView.layer.cornerRadius = cornerRadius
            insertSubview(containerView, at: 0)
            
            // Blur effect
            let blurEffect = UIBlurEffect(style: .systemUltraThinMaterial)
            blurEffectView.effect = blurEffect
            blurEffectView.translatesAutoresizingMaskIntoConstraints = false
            blurEffectView.clipsToBounds = true
            blurEffectView.layer.cornerRadius = cornerRadius
            containerView.addSubview(blurEffectView)
            
            // Constraints: Match blur to container
            NSLayoutConstraint.activate([
                blurEffectView.topAnchor.constraint(equalTo: containerView.topAnchor),
                blurEffectView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
                blurEffectView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
                blurEffectView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor)
            ])
            
            // Match button bounds to container
            NSLayoutConstraint.activate([
                containerView.topAnchor.constraint(equalTo: topAnchor),
                containerView.leadingAnchor.constraint(equalTo: leadingAnchor),
                containerView.trailingAnchor.constraint(equalTo: trailingAnchor),
                containerView.bottomAnchor.constraint(equalTo: bottomAnchor)
            ])
        }
        self.heightAnchor.constraint(equalToConstant: 48).isActive = true
    }
}
