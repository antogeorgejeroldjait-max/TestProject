////
////  CarspaProgressIndicatorView.swift
////  TestProject
////
////  Created by Paranjothi iOS MacBook Pro on 30/07/25.
////
//
//import UIKit
//import Lottie
//
//class MYProgressIndicatorView: UIView {
//    
//    let animationView = LottieAnimationView()
//    let animationFileName: String
//    let logoImageView = UIImageView()
//    
//    init(animationFileName: String, frame: CGRect = .zero) {
//        self.animationFileName = animationFileName
//        super.init(frame: frame)
//        setupUI()
//        startLoadingAnimation()
//        applyColorScheme()
//    }
//    
//    required init?(coder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
//    
//    private func setupUI() {
//        backgroundColor = UIColor.clear
//        
//        animationView.translatesAutoresizingMaskIntoConstraints = false
//        animationView.contentMode = .scaleAspectFit
//        addSubview(animationView)
//        
//        NSLayoutConstraint.activate([
//            animationView.widthAnchor.constraint(equalToConstant: UIScreen.main.bounds.width * 0.25),
//            animationView.heightAnchor.constraint(equalToConstant: UIScreen.main.bounds.height * 0.125),
//            animationView.centerXAnchor.constraint(equalTo: centerXAnchor),
//            animationView.centerYAnchor.constraint(equalTo: centerYAnchor)
//        ])
//        
//        logoImageView.image = UIImage(named: "carspaLogo") // Replace with actual image name
//        logoImageView.contentMode = .scaleAspectFit
//        logoImageView.translatesAutoresizingMaskIntoConstraints = false
//        animationView.addSubview(logoImageView)
//        
//        NSLayoutConstraint.activate([
//            logoImageView.centerXAnchor.constraint(equalTo: animationView.centerXAnchor),
//            logoImageView.centerYAnchor.constraint(equalTo: animationView.centerYAnchor),
//            logoImageView.widthAnchor.constraint(equalToConstant: UIScreen.main.bounds.width * 0.075),
//            logoImageView.heightAnchor.constraint(equalToConstant: UIScreen.main.bounds.height * 0.0375)
//        ])
//    }
//    
//    private func startLoadingAnimation() {
//        animationView.animation = LottieAnimation.named(animationFileName)
//        animationView.loopMode = .loop
//        animationView.play()
//        animationView.layer.cornerRadius = UIScreen.main.bounds.height * 0.0625
//    }
//    
//    private func applyColorScheme() {
//        let indicatorColor: UIColor = traitCollection.userInterfaceStyle == .dark ? .white : .black
//        animationView.setValueProvider(
//            ColorValueProvider(indicatorColor.lottieColorValue),
//            keypath: AnimationKeypath(keypath: "**.Color")
//        )
//        logoImageView.tintColor = indicatorColor
//    }
//    
//    func stopLoadingAnimation() {
//        animationView.stop()
//        animationView.removeFromSuperview()
//    }
//    
//    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
//        super.traitCollectionDidChange(previousTraitCollection)
//        if traitCollection.hasDifferentColorAppearance(comparedTo: previousTraitCollection) {
//            applyColorScheme()
//        }
//    }
//}
