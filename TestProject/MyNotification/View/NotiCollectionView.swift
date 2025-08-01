//
//  NotiCollectionView.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 30/07/25.
//

import Foundation
import UIKit

class NotiCollectionView : UICollectionViewCell {
        
        var notifiImage = UIImageView()
        var notificationText = UILabel()
        
        override init(frame: CGRect) {
            super.init(frame: frame)
            
            contentView.layer.cornerRadius = 14
            contentView.layer.shadowColor = UIColor.black.cgColor
            contentView.layer.shadowOffset = CGSize(width: 2, height: 2)
            contentView.layer.shadowRadius = 4
            contentView.layer.masksToBounds = false
            
            notifiImage.layer.cornerRadius = 8
            notifiImage.translatesAutoresizingMaskIntoConstraints = false
            notifiImage.tintColor = UIColor.purple.withAlphaComponent(0.5)
            notifiImage.contentMode = .scaleToFill
            
            notificationText.translatesAutoresizingMaskIntoConstraints = false
            notificationText.textColor = .white
            notificationText.textAlignment = .center
            notificationText.font = UIFont.boldSystemFont(ofSize: 13)
//            notificationText.backgroundColor = .orange
            
            contentView.addSubview(notifiImage)
            notifiImage.addSubview(notificationText)
            
            NSLayoutConstraint.activate([
//                notifiImage.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
                notifiImage.topAnchor.constraint(equalTo: contentView.topAnchor),
                notifiImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
                notifiImage.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
                notifiImage.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
//                notifiImage.heightAnchor.constraint(equalToConstant: 130),
//                notifiImage.widthAnchor.constraint(equalToConstant: 250),
                
//                notificationText.topAnchor.constraint(equalTo: contentView.bottomAnchor, constant: 10),
                notificationText.leadingAnchor.constraint(equalTo: notifiImage.leadingAnchor, constant: 4),
                notificationText.trailingAnchor.constraint(equalTo: notifiImage.trailingAnchor, constant: -4),
                notificationText.bottomAnchor.constraint(equalTo: notifiImage.bottomAnchor, constant: -16),
                notificationText.heightAnchor.constraint(equalToConstant: 30)
            ])
        }
        
        required init?(coder: NSCoder) {
            fatalError("init(coder:) has not been implemented")
        }
    }


