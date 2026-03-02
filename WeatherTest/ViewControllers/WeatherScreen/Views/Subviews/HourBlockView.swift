//
//  HourBlockView.swift
//  WeatherTest
//
//  Created by Asan Ametov on 22.02.2026.
//

import UIKit

class HourBlockView: UIView {
    
    lazy var contentView: UIView = {
        let view = GlassView(frame: .zero)
        view.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(view)
        view.layer.cornerRadius = 12
        view.layer.masksToBounds = true
        NSLayoutConstraint.activate([
            view.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 16),
            view.topAnchor.constraint(equalTo: self.topAnchor),
            view.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -16),
            view.bottomAnchor.constraint(equalTo: self.bottomAnchor)
        ])
        return view
    }()
    
    lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = .white
        label.font = UIFont.systemFont(ofSize: 14)
        contentView.addSubview(label)
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            label.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            label.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12)
        ])
        return label
    }()
    
    lazy var deviderView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .white.withAlphaComponent(0.3)
        self.contentView.addSubview(view)
        NSLayoutConstraint.activate([
            view.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            view.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            view.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            view.heightAnchor.constraint(equalToConstant: 1)
        ])
        return view
    }()
    
    lazy var collectionView: UICollectionView = {
        let horizontalLayout = UICollectionViewFlowLayout()
        horizontalLayout.scrollDirection = .horizontal
        horizontalLayout.minimumLineSpacing = 8
        horizontalLayout.estimatedItemSize = UICollectionViewFlowLayout.automaticSize
        let collection = UICollectionView(frame: .zero, collectionViewLayout: horizontalLayout)
        collection.translatesAutoresizingMaskIntoConstraints = false
        collection.backgroundColor = .clear
        collection.clipsToBounds = false
        collection.contentInset = UIEdgeInsets(top: 8, left: 0, bottom: 8, right: 10)
        self.contentView.addSubview(collection)
        NSLayoutConstraint.activate([
            collection.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            collection.topAnchor.constraint(equalTo: deviderView.bottomAnchor, constant: 12),
            collection.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            collection.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            collection.heightAnchor.constraint(equalToConstant: 132)
        ])

        collection.register(HourEventCell.self)
        collection.showsVerticalScrollIndicator = false
        collection.showsHorizontalScrollIndicator = false
        return collection
    }()
}
