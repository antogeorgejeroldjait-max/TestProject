//
//  AppDelegate.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 29/07/25.
//

import UIKit
import FirebaseCore

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        
        // Configure Firebase
        FirebaseApp.configure()
        
        // Create window
        window = UIWindow(frame: UIScreen.main.bounds)
        
        // Determine whether to show Intro or Home
        let hasSeenIntro = UserDefaults.standard.bool(forKey: "hasSeenIntro")
        let rootVC: UIViewController = hasSeenIntro ? HomeViewController() : IntroViewController()
        
        let navController = UINavigationController(rootViewController: rootVC)
        window?.rootViewController = navController
        window?.makeKeyAndVisible()
        
        // Apply user-selected interface style
        applyDarkModeFromUserDefaults()
        
        return true
    }
}
 

// MARK: - Interface Style Handling
extension AppDelegate {
    
    func applyDarkModeFromUserDefaults() {
        let isDarkModeEnabled = MyUserdefault.isDarkModeEnabled
        let isLightModeEnabled = MyUserdefault.isLightModeEnabled
        let isSystemDefaultModeEnabled = MyUserdefault.isSystemDefaultModeEnabled

        UIApplication.shared.windows.forEach { window in
            switch (isSystemDefaultModeEnabled, isDarkModeEnabled, isLightModeEnabled) {
            case (true, _, _):
                window.overrideUserInterfaceStyle = .unspecified
            case (_, true, _):
                window.overrideUserInterfaceStyle = .dark
            case (_, _, true):
                window.overrideUserInterfaceStyle = .light
            default:
                window.overrideUserInterfaceStyle = .unspecified
            }
        }
    }
}
