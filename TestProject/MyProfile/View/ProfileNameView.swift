//
//  ProfileNameView.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 01/08/25.
//

import Foundation
import UIKit

class ProfileNameView: UIView {
    
    lazy var NameView = CreateView.setView(backgroundColor: .clear, cornerRadius: 8, borderColor: .clear, borderWidth: 1)
    
    lazy var nameLabel = createLable.setLable(text: "Gokul", textColor: .darkGray, font: .systemFont(ofSize: 16), backgroundColor: .clear, textAlignmet: .center, noOfLines: 1, cornerRadius: 2)
    
    lazy var mailLabel = createLable.setLable(text: "Gokul@gmail.com", textColor: .darkGray, font: .systemFont(ofSize: 16), backgroundColor: .clear, textAlignmet: .center, noOfLines: 1, cornerRadius: 2)
    
    
    override init(frame: CGRect) {
            super.init(frame: frame)
        setUpView()
        }

        required init?(coder: NSCoder) {
            super.init(coder: coder)
            setUpView()
        }
    
    func setUpView(){
        
        NameView.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        mailLabel.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(NameView)
        NameView.addSubview(nameLabel)
        NameView.addSubview(mailLabel)
        
        
        NSLayoutConstraint.activate([
            
            NameView.topAnchor.constraint(equalTo: topAnchor),
            NameView.leadingAnchor.constraint(equalTo: leadingAnchor),
            NameView.trailingAnchor.constraint(equalTo: trailingAnchor),
            NameView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            nameLabel.topAnchor.constraint(equalTo: NameView.topAnchor),
            nameLabel.leadingAnchor.constraint(equalTo: NameView.leadingAnchor),
            nameLabel.trailingAnchor.constraint(equalTo: NameView.trailingAnchor),
//            nameLabel.bottomAnchor.constraint(equalTo: mailLabel.topAnchor),
            nameLabel.heightAnchor.constraint(equalToConstant: 40),
            
            mailLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor),
            mailLabel.leadingAnchor.constraint(equalTo: NameView.leadingAnchor),
            mailLabel.trailingAnchor.constraint(equalTo: NameView.trailingAnchor),
            mailLabel.bottomAnchor.constraint(equalTo: NameView.bottomAnchor)
            
        ])
        
    }

    
}
