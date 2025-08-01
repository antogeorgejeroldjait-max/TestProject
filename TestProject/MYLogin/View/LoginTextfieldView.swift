//
//  LoginTextfieldView.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 01/08/25.
//


import UIKit

class LoginTextfieldView: UIView {
    
    let firstNameField = LoginTextfieldInsideView(placeholder: "Enter full name", icon: UIImage(systemName: "person")!)
    let emailField = LoginTextfieldInsideView(placeholder: "Enter email", icon: UIImage(systemName: "envelope")!)
    let passwordField = LoginTextfieldInsideView(placeholder: "Enter password", icon: UIImage(systemName: "lock")!)
    
    var emailTextField: UITextField { emailField.textField }
    var passwordTextField: UITextField { passwordField.textField }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setUpView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setUpView()
    }

    private func setUpView() {
        [firstNameField, emailField, passwordField].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            firstNameField.topAnchor.constraint(equalTo: topAnchor, constant: 30),
            firstNameField.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            firstNameField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            firstNameField.heightAnchor.constraint(equalToConstant: 50),
                        
            emailField.topAnchor.constraint(equalTo: firstNameField.bottomAnchor, constant: 20),
            emailField.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            emailField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            emailField.heightAnchor.constraint(equalToConstant: 50),
            
            passwordField.topAnchor.constraint(equalTo: emailField.bottomAnchor, constant: 20),
            passwordField.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            passwordField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            passwordField.heightAnchor.constraint(equalToConstant: 50),
        ])
    }
}
