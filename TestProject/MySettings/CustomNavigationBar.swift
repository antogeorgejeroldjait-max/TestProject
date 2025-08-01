//
//  CustomNavigationBar.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 31/07/25.
//
import UIKit

struct CustomNavigationBar {
    
    static func setup(
        on view: UIView,
        top: CGFloat,
        title: String,
        alignment: NSTextAlignment,
        backAction: @escaping () -> Void
    ) -> UIView {
        
        // Create the navigation bar view
        let customNavBar = UIView()
        customNavBar.backgroundColor = .systemBackground
        customNavBar.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        customNavBar.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(customNavBar)
        
        // Create back button
        let backButton = CustomButton(style: .back, action: backAction)
        backButton.tintColor = .darkGray
        backButton.translatesAutoresizingMaskIntoConstraints = false
        
        // Create title label
        let titleLabel = CreateLabel.setLabel(
            font: .boldSystemFont(ofSize: 17),
            textColor: .darkGray,
            textAlignment: alignment,
            text: title
        )
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        customNavBar.addSubview(backButton)
        customNavBar.addSubview(titleLabel)
        
//        titleLabel.backgroundColor = .orange
//        backButton.backgroundColor = .yellow
        
        // Add constraints
        NSLayoutConstraint.activate([
            // Custom nav bar constraints
            customNavBar.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            customNavBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            customNavBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            customNavBar.heightAnchor.constraint(equalToConstant: 70),
            
            // Back button constraints
            backButton.leadingAnchor.constraint(equalTo: customNavBar.leadingAnchor, constant: 10),
            backButton.centerYAnchor.constraint(equalTo: customNavBar.centerYAnchor),
            backButton.widthAnchor.constraint(equalToConstant: 50),
            backButton.heightAnchor.constraint(equalToConstant: 50),
            
            // Title label constraints
            titleLabel.centerYAnchor.constraint(equalTo: customNavBar.centerYAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: backButton.trailingAnchor, constant: -45),
            titleLabel.trailingAnchor.constraint(equalTo: customNavBar.trailingAnchor, constant: -10),
            titleLabel.heightAnchor.constraint(equalToConstant: 30)
        ])
        
        return customNavBar
    }
}

