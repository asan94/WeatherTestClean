//
//  SliderRangeView.swift
//  WeatherTest
//
//  Created by Asan Ametov on 24.02.2026.
//

import UIKit

final class SliderRangeView: UIView {

    var startPosition: CGFloat = 0 {
        didSet { setNeedsLayout() }
    }
    var endPosition: CGFloat = 1 {
        didSet { setNeedsLayout() }
    }
    
    var showKnob: Bool = true {
        didSet { knobView.isHidden = !showKnob }
    }
    
    private let slotView = UIView()
    private let rangeView = UIView()
    private let knobView = UIView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    private func setup() {
        backgroundColor = .clear

        slotView.backgroundColor = UIColor(white: 1, alpha: 0.12)
        slotView.layer.cornerRadius = 3

        rangeView.backgroundColor = .systemTeal
        rangeView.layer.cornerRadius = 3
        rangeView.clipsToBounds = true

        knobView.backgroundColor = .white
        knobView.layer.cornerRadius = 4
        knobView.layer.masksToBounds = true

        [slotView, rangeView, knobView].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            addSubview($0)
        }

        NSLayoutConstraint.activate([
            slotView.leadingAnchor.constraint(equalTo: leadingAnchor),
            slotView.trailingAnchor.constraint(equalTo: trailingAnchor),
            slotView.centerYAnchor.constraint(equalTo: centerYAnchor),
            slotView.heightAnchor.constraint(equalToConstant: 6),

            rangeView.centerYAnchor.constraint(equalTo: slotView.centerYAnchor),
            rangeView.heightAnchor.constraint(equalTo: slotView.heightAnchor),

            knobView.centerYAnchor.constraint(equalTo: slotView.centerYAnchor),
            knobView.widthAnchor.constraint(equalToConstant: 8),
            knobView.heightAnchor.constraint(equalToConstant: 8)
        ])
    }

    override func layoutSubviews() {
        super.layoutSubviews()

        let width = slotView.bounds.width
        let startX = width * max(0, min(1, startPosition))
        let endX   = width * max(0, min(1, endPosition))

        let rangeFrame = CGRect(
            x: slotView.frame.minX + startX,
            y: slotView.frame.minY,
            width: max(2, endX - startX),
            height: slotView.bounds.height
        )
        rangeView.frame = rangeFrame

        knobView.center = CGPoint(
            x: rangeFrame.maxX,
            y: slotView.center.y
        )
    }
}
