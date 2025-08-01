//
//  LoginTextfieldInsideView.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 01/08/25.
//

import Foundation
import UIKit

class LoginTextfieldInsideView: UIView {
    
    private let iconImageView = UIImageView()
    let textField = UITextField()
    
    init(placeholder: String, icon: UIImage) {
        super.init(frame: .zero)
        setupView(placeholder: placeholder, icon: icon)
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    private func setupView(placeholder: String, icon: UIImage) {
        // Style the container
        self.layer.borderColor = UIColor.lightGray.cgColor
        self.layer.borderWidth = 1.0
        self.layer.cornerRadius = 8
        self.clipsToBounds = true
        self.backgroundColor = .white
        
        // Setup icon image view
        iconImageView.image = icon
        iconImageView.contentMode = .scaleAspectFit
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        
        // Setup text field
        textField.placeholder = placeholder
        textField.borderStyle = .none
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.font = .systemFont(ofSize: 16)
        textField.textColor = .label
        textField.clearButtonMode = .whileEditing
        
        // Add subviews
        self.addSubview(iconImageView)
        self.addSubview(textField)
        
        // Constraints
        NSLayoutConstraint.activate([
            iconImageView.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 12),
            iconImageView.centerYAnchor.constraint(equalTo: self.centerYAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 20),
            iconImageView.heightAnchor.constraint(equalToConstant: 20),
            
            textField.leadingAnchor.constraint(equalTo: iconImageView.trailingAnchor, constant: 12),
            textField.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -12),
            textField.topAnchor.constraint(equalTo: self.topAnchor),
            textField.bottomAnchor.constraint(equalTo: self.bottomAnchor),
            textField.heightAnchor.constraint(equalToConstant: 44)
        ])
    }
}
