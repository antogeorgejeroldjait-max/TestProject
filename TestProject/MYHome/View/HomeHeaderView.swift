//
//  HomeHeaderView.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 29/07/25.
//

import Foundation
import UIKit
import Lottie

class HomeHeaderView: UIView{
    
    private var isFavorited = false

    
    weak var delegate: HomeHeaderViewDelegate?
    
    lazy var headerContainerViews: UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()
    
    lazy var headerContainerView = CreateView.setView(backgroundColor: .clear, cornerRadius: 8, borderColor: .clear, borderWidth: 1)
    
    lazy var headinglabel = createLable.setLable(text: "MY app", textColor: .white, font: UIFont.boldSystemFont(ofSize: 13), backgroundColor: .clear, textAlignmet: .left, noOfLines: 1, cornerRadius: 0)
    lazy var subHeadingLable = createLable.setLable(text: "Explore", textColor: .white, font: UIFont.boldSystemFont(ofSize: 13), backgroundColor: .clear, textAlignmet: .left, noOfLines: 1, cornerRadius: 1)
    
    lazy var cardButton = CreateButton.sdetButton(backgroundColor: .white, tintColor: .primaryBlue, text: "", font: .boldSystemFont(ofSize: 16), borderColor: .white, setImage: UIImage(systemName: "cart"), cornerRadius: 8)
    
    lazy var profileButton = CreateButton.sdetButton(backgroundColor: .white, tintColor: .primaryBlue, text: "", font: .boldSystemFont(ofSize: 16), borderColor: .white, setImage: UIImage(systemName: "person.fill"), cornerRadius: 8)
    
    lazy var notificationButton = CreateButton.sdetButton(backgroundColor: .white, tintColor: .primaryBlue, text: "", font: .boldSystemFont(ofSize: 16), borderColor: .white, setImage: UIImage(systemName: "bell.fill"), cornerRadius: 8)
    
    lazy var settingButton = CreateButton.sdetButton(backgroundColor: .white, tintColor: .primaryBlue, text: "", font: .boldSystemFont(ofSize: 16), borderColor: .white, setImage: UIImage(systemName: "books.vertical.fill"), cornerRadius: 8)
    
    lazy var favImageButton = CreateButton.sdetButton(backgroundColor: .white, tintColor: .primaryBlue, text: "", font: .boldSystemFont(ofSize: 16), borderColor: .white, setImage: UIImage(systemName: "heart.fill"), cornerRadius: 8)
    
    lazy var lottieButton: LottieAnimationView = {
        let animation = LottieAnimation.named("Burn_calories")
        let view = LottieAnimationView(animation: animation)
        view.translatesAutoresizingMaskIntoConstraints = false
        view.loopMode = .playOnce
        view.contentMode = .scaleAspectFit
        view.backgroundColor = .white
        view.isUserInteractionEnabled = true
        return view
    }()

    lazy var favoriteTap: UITapGestureRecognizer = {
        let tap = UITapGestureRecognizer(target: self, action: #selector(favoriteTapped))
        return tap
    }()
   
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setUp()
        favImageButton.isHidden = false
        lottieButton.isHidden = true
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setUp()
        favImageButton.isHidden = false
        lottieButton.isHidden = true
    }
    
    
    private func setUp(){
        
        cardButton.addTarget(self, action: #selector(cartButtonTapped), for: .touchUpInside)
        profileButton.addTarget(self, action: #selector(profileButtonTapped), for: .touchUpInside)
        settingButton.addTarget(self, action: #selector(settingButtonTapped), for: .touchUpInside)
        notificationButton.addTarget(self, action: #selector(notificationButtonTapped), for: .touchUpInside)
        favImageButton.addTarget(self, action: #selector(favImageButtonTapped), for: .touchUpInside)
        

        
        addSubview(headerContainerView)
        
        headerContainerView.addSubview(favImageButton)
        headerContainerView.addSubview(lottieButton)
        lottieButton.addGestureRecognizer(favoriteTap)

        
        headerContainerView.addSubview(headinglabel)
        headerContainerView.addSubview(subHeadingLable)
        headerContainerView.addSubview(settingButton)
        headerContainerView.addSubview(notificationButton)
        headerContainerView.addSubview(profileButton)
        headerContainerView.addSubview(cardButton)
        
        
        setUpConstraints()
    }
    
    private func setUpConstraints(){
        
        headerContainerView.translatesAutoresizingMaskIntoConstraints = false
        headinglabel.translatesAutoresizingMaskIntoConstraints = false
        subHeadingLable.translatesAutoresizingMaskIntoConstraints = false
        settingButton.translatesAutoresizingMaskIntoConstraints = false
        notificationButton.translatesAutoresizingMaskIntoConstraints = false
        profileButton.translatesAutoresizingMaskIntoConstraints = false
        cardButton.translatesAutoresizingMaskIntoConstraints = false
        favImageButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            
            headerContainerView.topAnchor.constraint(equalTo: topAnchor),
            headerContainerView.leadingAnchor.constraint(equalTo: leadingAnchor,constant: 10),
            headerContainerView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -10),
            headerContainerView.heightAnchor.constraint(equalToConstant: 70),
            
            settingButton.leadingAnchor.constraint(equalTo: headerContainerView.leadingAnchor, constant: 10),
            settingButton.centerYAnchor.constraint(equalTo: headerContainerView.centerYAnchor),
            settingButton.heightAnchor.constraint(equalToConstant: 40),
            settingButton.widthAnchor.constraint(equalToConstant: 40),
            
            headinglabel.leadingAnchor.constraint(equalTo: settingButton.trailingAnchor, constant: 15),
            headinglabel.topAnchor.constraint(equalTo: headerContainerView.topAnchor, constant: 10),
//            headinglabel.heightAnchor.constraint(equalToConstant: 50),
            
            subHeadingLable.leadingAnchor.constraint(equalTo: settingButton.trailingAnchor, constant: 10),
            subHeadingLable.topAnchor.constraint(equalTo: headinglabel.bottomAnchor, constant: 5),
//            subHeadingLable.heightAnchor.constraint(equalToConstant: 50),
            
            
            cardButton.trailingAnchor.constraint(equalTo: headerContainerView.trailingAnchor, constant: -10),
            cardButton.centerYAnchor.constraint(equalTo: headerContainerView.centerYAnchor),
            cardButton.heightAnchor.constraint(equalToConstant: 40),
            cardButton.widthAnchor.constraint(equalToConstant: 40),
            
            profileButton.trailingAnchor.constraint(equalTo: cardButton.leadingAnchor, constant: -10),
            profileButton.centerYAnchor.constraint(equalTo: headerContainerView.centerYAnchor),
            profileButton.heightAnchor.constraint(equalToConstant: 40),
            profileButton.widthAnchor.constraint(equalToConstant: 40),
            
            notificationButton.trailingAnchor.constraint(equalTo: profileButton.leadingAnchor, constant: -10),
            notificationButton.centerYAnchor.constraint(equalTo: headerContainerView.centerYAnchor),
            notificationButton.heightAnchor.constraint(equalToConstant: 40),
            notificationButton.widthAnchor.constraint(equalToConstant: 40),
            
            favImageButton.trailingAnchor.constraint(equalTo: notificationButton.leadingAnchor, constant: -10),
            favImageButton.centerYAnchor.constraint(equalTo: headerContainerView.centerYAnchor),
            favImageButton.heightAnchor.constraint(equalToConstant: 40),
            favImageButton.widthAnchor.constraint(equalToConstant: 40),
            
            lottieButton.trailingAnchor.constraint(equalTo: notificationButton.leadingAnchor, constant: -10),
            lottieButton.centerYAnchor.constraint(equalTo: headerContainerView.centerYAnchor),
            lottieButton.heightAnchor.constraint(equalToConstant: 40),
            lottieButton.widthAnchor.constraint(equalToConstant: 40),
            
        ])
    }
    
    @objc func favoriteTapped() {
        if isFavorited {
            // Play reverse animation (like → unlike)
            favImageButton.isHidden = true
            lottieButton.play(fromProgress: 1, toProgress: 0, loopMode: .playOnce)
        } else {
            // Play forward animation (unlike → like)
            favImageButton.isHidden = true
            lottieButton.play(fromProgress: 0, toProgress: 1, loopMode: .playOnce)
        }
        isFavorited.toggle()
        
        // Optional: add haptic feedback
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()
    }

    
    @objc private func settingButtonTapped() {
        delegate?.didTapSettingButton()
        let generator = UIImpactFeedbackGenerator(style: .heavy)
               generator.impactOccurred()
    }
    
    @objc private func cartButtonTapped() {
        delegate?.didTapCartButton()
        let generator = UIImpactFeedbackGenerator(style: .heavy)
               generator.impactOccurred()
    }
    
    @objc private func notificationButtonTapped(){
        delegate?.didTapNotificationButton()
        let generator = UIImpactFeedbackGenerator(style: .heavy)
               generator.impactOccurred()
    }
    
    @objc private func profileButtonTapped(){
        delegate?.didTapProfileButton()
        let generator = UIImpactFeedbackGenerator(style: .heavy)
               generator.impactOccurred()
    }
    
    @objc private func favImageButtonTapped(){
        lottieButton.isHidden = false
        favImageButton.isHidden = true
    }
}
