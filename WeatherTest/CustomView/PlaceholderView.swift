//
//  PlaceholderView.swift
//  WeatherTest
//
//  Created by Asan Ametov on 23.02.2026.
//

import UIKit

protocol PlaceholderViewDelegate: AnyObject {
    func didTapButton()
}

class PlaceholderView: UIView {
    
//    enum ButtonStyle {
//        case close
//        case reload
//    }
//    
//    var buttonStyle: ButtonStyle = .close
//
    weak var delegate: PlaceholderViewDelegate?
    
    convenience init(){
        self.init(frame:.zero)
        self.translatesAutoresizingMaskIntoConstraints = false
        let blurEffect = UIBlurEffect(style: .systemUltraThinMaterial)
        let effectView = UIVisualEffectView(effect: blurEffect)
        effectView.frame = UIScreen.main.bounds
        addSubview(effectView)
        NSLayoutConstraint.activate([
            effectView.topAnchor.constraint(equalTo: self.topAnchor),
            effectView.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            effectView.trailingAnchor.constraint(equalTo: self.trailingAnchor),
            effectView.bottomAnchor.constraint(equalTo: self.bottomAnchor)
        ])
    }

    lazy var imageView: UIImageView = {
        let img = UIImageView()
        self.addSubview(img)
        img.image = UIImage(.cloudPlaceholder)
        img.translatesAutoresizingMaskIntoConstraints = false
        addSubview(img)
        NSLayoutConstraint.activate([
            img.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            img.heightAnchor.constraint(equalToConstant: 150),
            img.widthAnchor.constraint(equalTo: img.heightAnchor)
        ])
        return img
    }()
    
    lazy var titleLbl: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        label.textColor = .white
        label.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        label.adjustsFontSizeToFitWidth = true
        label.minimumScaleFactor = 0.5
        addSubview(label)
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: self.imageView.bottomAnchor, constant: 16),
            label.centerYAnchor.constraint(equalTo: self.centerYAnchor, constant: 20),
            label.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            label.leadingAnchor.constraint(greaterThanOrEqualTo: self.leadingAnchor, constant: 20),
        ])
        return label
    }()
    
    lazy var messageLbl: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        label.textColor = .white
        label.adjustsFontSizeToFitWidth = true
        label.minimumScaleFactor = 0.5
        label.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        addSubview(label)
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: self.titleLbl.bottomAnchor, constant: 12),
            label.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            label.leadingAnchor.constraint(greaterThanOrEqualTo: self.leadingAnchor, constant: 20),
        ])
        return label
    }()
    
    lazy var button:UIButton = {
        let btn = GlassButton(frame: .zero)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.addTarget(self, action: #selector(buttonDidTap), for: .touchUpInside)
        addSubview(btn)
        NSLayoutConstraint.activate([
            btn.topAnchor.constraint(equalTo: self.messageLbl.bottomAnchor, constant: 20),
            btn.centerXAnchor.constraint(equalTo: self.centerXAnchor)
        ])
        return btn
    }()
    
    func setImageWithTitle(image: UIImage.ImageAlias, text: String, subtitle:String? = nil, buttonTitle:String? = nil) {
        self.isHidden = false
        self.imageView.image = UIImage(image)
        self.titleLbl.text = text
        self.messageLbl.text = subtitle ?? ""
        if let btntitle = buttonTitle {
            self.button.setTitle(btntitle, for: .selected)
            self.button.setTitle(btntitle, for: .normal)
            self.button.isHidden = false
        }
    }
    
    @objc func buttonDidTap() {
        self.delegate?.didTapButton()
    }
}
