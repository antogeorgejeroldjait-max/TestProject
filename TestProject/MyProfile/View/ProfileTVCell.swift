//
//  ProfileTVCell.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 01/08/25.
//

import UIKit

class ProfileCell: UITableViewCell {
    
    static let reuseIdentifiers = "ProfileCell"
    
    lazy var tvFirstImage = createImage.createImageView(contentMode: .scaleAspectFill, tintColor: .black, systemImageName: "", assetImageName: nil, cornerRadius: 0, backgroundColor: .clear, size: CGSize(width: 20, height: 20))
    
    lazy var tvText = createLable.setLable(text: "", textColor: .black, font: .systemFont(ofSize: 16), backgroundColor: .clear, textAlignmet: .center, noOfLines: 1, cornerRadius: 6)
    
    lazy var tvSecondImage = createImage.createImageView(contentMode: .scaleAspectFill, tintColor: .black, systemImageName: "", assetImageName: nil, cornerRadius: 0, backgroundColor: .clear, size: CGSize(width: 20, height: 20))
    
    lazy var containerView = CreateView.setView(backgroundColor: .lightGray.withAlphaComponent(0.5), cornerRadius: 20, borderColor: .white, borderWidth: 1)
    
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setUpView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setUpView()
    }
    
    private func setUpView() {
        // Customize your cell UI here
        
        addSubview(containerView)
        
        backgroundColor = .clear
        
        containerView.translatesAutoresizingMaskIntoConstraints = false
        tvFirstImage.translatesAutoresizingMaskIntoConstraints = false
        tvText.translatesAutoresizingMaskIntoConstraints = false
        tvSecondImage.translatesAutoresizingMaskIntoConstraints = false
        
        containerView.addSubview(tvFirstImage)
        containerView.addSubview(tvText)
        containerView.addSubview(tvSecondImage)
        
        containerView.layer.shadowColor = UIColor.black.cgColor
         containerView.layer.shadowOpacity = 0.2
         containerView.layer.shadowOffset = CGSize(width: 0, height: 2)
         containerView.layer.shadowRadius = 3
         containerView.layer.masksToBounds = false
         containerView.backgroundColor = .white
        
        NSLayoutConstraint.activate([
            
            containerView.topAnchor.constraint(equalTo: topAnchor, constant: 5),
            containerView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
            containerView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -10),
            containerView.bottomAnchor.constraint(equalTo: bottomAnchor),
            containerView.heightAnchor.constraint(equalToConstant: 60),
            
            tvFirstImage.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 10),
            tvFirstImage.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            
            tvText.leadingAnchor.constraint(equalTo: tvFirstImage.trailingAnchor, constant: 10),
            tvText.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            
            tvSecondImage.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -10),
            tvSecondImage.centerYAnchor.constraint(equalTo: containerView.centerYAnchor)
            
            
            
            
        ])
    }
}
