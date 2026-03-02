//
//  CloudLoaderView.swift
//  WeatherTest
//
//  Created by Asan Ametov on 22.02.2026.
//

import UIKit

final class CloudLoaderView: UIView {

    var fillColor: UIColor = UIColor.systemBackground.withAlphaComponent(0.96) {
        didSet { cloudLayer.fillColor = fillColor.cgColor }
    }
    var strokeColor: UIColor = UIColor.label.withAlphaComponent(0.14) {
        didSet { cloudLayer.strokeColor = strokeColor.cgColor }
    }

    var sheenAlpha: CGFloat = 0.22 { didSet { updateSheen() } }

    private let cloudLayer = CAShapeLayer()
    private let sheenLayer = CAGradientLayer()
    private var isAnimating = false

    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        commonInit()
    }

    private func commonInit() {
        isUserInteractionEnabled = false
        backgroundColor = .clear

        // cloud
        cloudLayer.fillColor = fillColor.cgColor
        cloudLayer.strokeColor = strokeColor.cgColor
        cloudLayer.lineWidth = 1.25
        cloudLayer.lineJoin = .round
        cloudLayer.shadowColor = UIColor.black.cgColor
        cloudLayer.shadowOpacity = 0.18
        cloudLayer.shadowRadius = 16
        cloudLayer.shadowOffset = CGSize(width: 0, height: 10)
        layer.addSublayer(cloudLayer)

        // sheen
        sheenLayer.startPoint = CGPoint(x: 0.0, y: 0.0)
        sheenLayer.endPoint   = CGPoint(x: 1.0, y: 1.0)
        sheenLayer.locations  = [-0.2, 0.0, 0.2]
        updateSheen()
        sheenLayer.mask = cloudLayer
        layer.addSublayer(sheenLayer)
    }

    func startAnimating() {
        guard !isAnimating else { return }
        isAnimating = true

        let float = CABasicAnimation(keyPath: "transform.translation.y")
        float.fromValue = -1.5
        float.toValue = 1.5
        float.duration = 2.2
        float.autoreverses = true
        float.repeatCount = .infinity
        float.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        layer.add(float, forKey: "cloud.float")

        let sheen = CABasicAnimation(keyPath: "locations")
        sheen.fromValue = [-0.4, -0.2, 0.0]
        sheen.toValue   = [ 1.0,  1.2, 1.4]
        sheen.duration = 1.6
        sheen.repeatCount = .infinity
        sheen.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        sheenLayer.add(sheen, forKey: "sheen.move")
    }

    func stopAnimating() {
        isAnimating = false
        layer.removeAnimation(forKey: "cloud.float")
        sheenLayer.removeAnimation(forKey: "sheen.move")
    }

    override func layoutSubviews() {
        super.layoutSubviews()

        let r = bounds.insetBy(dx: 6, dy: 6)
        let path = appleLikeCloudPath(in: r)

        cloudLayer.frame = bounds
        cloudLayer.path = path.cgPath
        cloudLayer.shadowPath = path.cgPath

        sheenLayer.frame = bounds
    }

    private func appleLikeCloudPath(in r: CGRect) -> UIBezierPath {
        let w = r.width
        let h = r.height

        let baseH = h * 0.40
        let base = CGRect(
            x: r.minX + w * 0.11,
            y: r.minY + h * 0.54,
            width: w * 0.80,
            height: baseH
        )

        let leftD  = w * 0.30
        let midD   = w * 0.42
        let rightD = w * 0.32

        let left = CGRect(
            x: r.minX + w * 0.14,
            y: r.minY + h * 0.36,
            width: leftD,
            height: leftD
        )
        let mid = CGRect(
            x: r.minX + w * 0.30,
            y: r.minY + h * 0.16,
            width: midD,
            height: midD
        )
        let right = CGRect(
            x: r.minX + w * 0.58,
            y: r.minY + h * 0.36,
            width: rightD,
            height: rightD
        )

        let p = UIBezierPath(roundedRect: base, cornerRadius: baseH / 2)
        p.append(UIBezierPath(ovalIn: left))
        p.append(UIBezierPath(ovalIn: mid))
        p.append(UIBezierPath(ovalIn: right))
        p.usesEvenOddFillRule = true
        return p
    }

    // MARK: - Sheen
    private func updateSheen() {
        let a = max(0, min(1, sheenAlpha))
        sheenLayer.colors = [
            UIColor.white.withAlphaComponent(0.0).cgColor,
            UIColor.white.withAlphaComponent(a).cgColor,
            UIColor.white.withAlphaComponent(0.0).cgColor
        ]
    }
}
