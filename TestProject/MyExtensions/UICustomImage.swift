//
//  UICustomImageView.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 29/07/25.
//

import Foundation
import UIKit

class createImage {
    
    static func createImageView(
        contentMode: UIView.ContentMode = .scaleAspectFit,
        tintColor: UIColor? = nil,
        systemImageName: String? = nil,
        assetImageName: String? = nil,
        cornerRadius: CGFloat = 0,
        backgroundColor: UIColor = .clear,
        size: CGSize? = nil
    ) -> UIImageView {
        
        let imageView = UIImageView()
        imageView.contentMode = contentMode
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = cornerRadius
        imageView.backgroundColor = backgroundColor
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        if let systemName = systemImageName, !systemName.isEmpty {
            imageView.image = UIImage(systemName: systemName)
        } else if let assetName = assetImageName, !assetName.isEmpty {
            imageView.image = UIImage(named: assetName)
        }
        
        if let tint = tintColor {
            imageView.tintColor = tint
        }
        
        if let size = size {
            NSLayoutConstraint.activate([
                imageView.widthAnchor.constraint(equalToConstant: size.width),
                imageView.heightAnchor.constraint(equalToConstant: size.height)
            ])
        }
        
        return imageView
    }
}
