//
//  SettingViewController.swift
//  Carspa
//
//  Created by Achu Anil's MacBook Pro on 19/08/24.
//

import UIKit
import FirebaseMessaging

class SettingViewController: BaseViewController {
    
    lazy var darkModeButton = CreateButton(title: Strings.darkModeText, action: #selector(modeButtonTapped(_:)))
    lazy var lightModeButton = CreateButton(title: Strings.lightModeText, action: #selector(modeButtonTapped(_:)))
    lazy var systemDefaultModeButton = CreateButton(title: Strings.deviceDefault, action: #selector(modeButtonTapped(_:)))
    lazy var notificationButton = CreateButton(title: Strings.notificationText, action: #selector(notificationButtonTapped))
    lazy var notificationSwitch = createSwitch(isOn: MyUserdefault.areNotificationsEnabled, action: #selector(notificationButtonTapped))
    lazy var notificationLabel = CreateLabel.setLabel(font: .boldSystemFont(ofSize: 17), textColor: .darkomodecolor1, text: Strings.notificationText)
    lazy var themeLabel = CreateLabel.setLabel(font: .boldSystemFont(ofSize: 17), textColor: .darkomodecolor1, text: Strings.darkModeTitle)
    
    private func createSwitch(isOn: Bool, action: Selector) -> UISwitch {
        let toggleSwitch = UISwitch()
        toggleSwitch.isOn = isOn
        toggleSwitch.onTintColor = .blue
        toggleSwitch.addTarget(self, action: action, for: .valueChanged)
        return toggleSwitch
    }
    lazy var buttonStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [lightModeButton, darkModeButton, systemDefaultModeButton])
        stackView.axis = .horizontal
        stackView.spacing = 0
        stackView.layer.borderWidth = 1
        stackView.layer.borderColor = UIColor.lightGray.cgColor
        stackView.layer.cornerRadius = 8
        stackView.layer.masksToBounds = true
        return stackView
    }()
    private lazy var customNavBar: UIView = {
        CustomNavigationBar.setup(
            on: view, top: 20,
            title: "setting", alignment: .center
        ) { [weak self] in
            self?.smartDismissOrPop()
        }
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
//        backgroundView.image = .signUpImg
        setupUI()
        updateUIStates()
        self.navigationController?.setNavigationBarHidden(true, animated: false)
        self.navigationItem.hidesBackButton = true
    }
    
    private func CreateButton(title: String, action: Selector) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(.darkomodecolor1, for: .normal)
        button.layer.borderWidth = 0.5
        button.layer.borderColor = UIColor.lightGray.cgColor
        button.addTarget(self, action: action, for: .touchUpInside)
        return button
    }
    
    private func setupUI() {
        // Add subviews
        buttonStackView.translatesAutoresizingMaskIntoConstraints = false
        themeLabel.translatesAutoresizingMaskIntoConstraints = false
        notificationLabel.translatesAutoresizingMaskIntoConstraints = false
        notificationSwitch.translatesAutoresizingMaskIntoConstraints = false
        layoutView.translatesAutoresizingMaskIntoConstraints = false

        layoutView.addSubview(buttonStackView)
        layoutView.addSubview(themeLabel)
        layoutView.addSubview(notificationLabel)
        layoutView.addSubview(notificationSwitch)
        view.addSubview(layoutView)
        
        layoutView.layer.cornerRadius = 0
        
        // backgroundView fills the entire screen
        NSLayoutConstraint.activate([

            
            // layoutView below customNavBar
            layoutView.topAnchor.constraint(equalTo: customNavBar.bottomAnchor),
            layoutView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            layoutView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            layoutView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            // themeLabel
            themeLabel.topAnchor.constraint(equalTo: layoutView.topAnchor, constant: 20),
            themeLabel.leadingAnchor.constraint(equalTo: layoutView.leadingAnchor, constant: 20),
            themeLabel.heightAnchor.constraint(equalToConstant: 30),
            
            // buttonStackView
            buttonStackView.topAnchor.constraint(equalTo: themeLabel.bottomAnchor, constant: 20),
            buttonStackView.leadingAnchor.constraint(equalTo: layoutView.leadingAnchor, constant: 20),
            buttonStackView.trailingAnchor.constraint(equalTo: layoutView.trailingAnchor, constant: -20),
            buttonStackView.heightAnchor.constraint(equalToConstant: 50),
            
            // notificationLabel
            notificationLabel.topAnchor.constraint(equalTo: systemDefaultModeButton.bottomAnchor, constant: 30),
            notificationLabel.leadingAnchor.constraint(equalTo: layoutView.leadingAnchor, constant: 20),
            
            // notificationSwitch
            notificationSwitch.trailingAnchor.constraint(equalTo: layoutView.trailingAnchor, constant: -20),
            notificationSwitch.centerYAnchor.constraint(equalTo: notificationLabel.centerYAnchor)
        ])
        
        // Fixed width buttons (you might also need to set height or position these in a stack)
        systemDefaultModeButton.translatesAutoresizingMaskIntoConstraints = false
        lightModeButton.translatesAutoresizingMaskIntoConstraints = false
        darkModeButton.translatesAutoresizingMaskIntoConstraints = false
        
        systemDefaultModeButton.widthAnchor.constraint(equalToConstant: 110).isActive = true
        lightModeButton.widthAnchor.constraint(equalToConstant: 100).isActive = true
        darkModeButton.widthAnchor.constraint(equalToConstant: 100).isActive = true
    }

    private func updateUIStates() {
        updateButtonAppearance(button: darkModeButton, isSelected: MyUserdefault.isDarkModeEnabled)
        updateButtonAppearance(button: lightModeButton, isSelected: MyUserdefault.isLightModeEnabled)
        updateButtonAppearance(button: systemDefaultModeButton, isSelected: MyUserdefault.isSystemDefaultModeEnabled)
        updateButtonAppearance(button: notificationButton, isSelected: MyUserdefault.areNotificationsEnabled)
    }
    private func updateButtonAppearance(button: UIButton, isSelected: Bool) {
        button.backgroundColor = isSelected ? .blue.withAlphaComponent(0.75) : .clear
        button.tintColor = isSelected ? .white : .darkGray
    }
    @objc private func modeButtonTapped(_ sender: UIButton) {
        switch sender {
        case darkModeButton:
            setMode(isDarkMode: true, isLightMode: false, isSystemDefault: false)
        case lightModeButton:
            setMode(isDarkMode: false, isLightMode: true, isSystemDefault: false)
        case systemDefaultModeButton:
            setMode(isDarkMode: false, isLightMode: false, isSystemDefault: true)
        default:
            break
        }
        updateUIStates()
    }
    private func setMode(isDarkMode: Bool, isLightMode: Bool, isSystemDefault: Bool) {
        MyUserdefault.isDarkModeEnabled = isDarkMode
        MyUserdefault.isLightModeEnabled = isLightMode
        MyUserdefault.isSystemDefaultModeEnabled = isSystemDefault
        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "darkModeChanged"), object: nil)
        AppDelegate().applyDarkModeFromUserDefaults()
    }
    @objc private func notificationButtonTapped() {
        MyUserdefault.areNotificationsEnabled.toggle()
        if MyUserdefault.areNotificationsEnabled {
            subscribeToNotificationsTopic()
        } else {
            unsubscribeFromNotificationsTopic()
        }
        updateButtonAppearance(button: notificationButton, isSelected: MyUserdefault.areNotificationsEnabled)
    }
    private func subscribeToNotificationsTopic() {
        Messaging.messaging().subscribe(toTopic: "notificationTopic")
//        alertManager.showAlert(on: self, type: .success(message: "notificationsEnabledMessage"))
    }
    
    private func unsubscribeFromNotificationsTopic() {
        Messaging.messaging().unsubscribe(fromTopic: "notificationTopic")
//        alertManager.showAlert(on: self, type: .success(message: "notificationsDisabledMessage"))
    }

}
extension SettingViewController {
    enum Mode {
        case darkMode, lightMode, systemDefault
    }
}
