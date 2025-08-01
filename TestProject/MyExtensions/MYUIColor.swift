//
//  MY - UIColor.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 31/07/25.
//

import Foundation
import UIKit
import Lottie

extension UIColor {
    
    /*
     App White Color
     RGB - UIColor(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
     HEX - FFFFFF
     */
    static let appWhiteColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
    
    /*
     App Black Color
     RGB - UIColor(red: 0.0, green: 0.0, blue: 0.0, alpha: 1.0)
     HEX - 000000
     */
    static let appBlackColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
    
    
    /*
     Gray Color
     RGB - UIColor(red: 0.7219, green: 0.7403, blue: 0.7403, alpha: 1.0)
     HEX - eeeeee
     */
    static let grayColr = #colorLiteral(red: 0.7219447494, green: 0.7403685451, blue: 0.7403470972, alpha: 1)
    
    /*
     Voilet medium Color
     RGB - UIColor(red: 0.5011, green: 0.40711, blue: 0.5599, alpha: 1.0)
     HEX - eeeeee
     */
    static let primaryColor = #colorLiteral(red: 0.5011683106, green: 0.4071121812, blue: 1, alpha: 0.5599468307)
    
    /*
     Voilet medium Color
     RGB - UIColor(red: 0.5011, green: 0.40711, blue: 0.5599, alpha: 1.0)
     HEX - eeeeee
     */
    static let primaryBlue = #colorLiteral(red: 0.4676936865, green: 0.4991523623, blue: 0.941693306, alpha: 1)
    
    
    static let searchbartextcolor = UIColor(named: "searchBarTextColor") ?? .darkGray
        
    static let darkomodecolor1 = UIColor { $0.userInterfaceStyle == .dark ? .appWhiteColor : .appBlackColor }
    
    static let darkColor = UIColor { $0.userInterfaceStyle == .dark ? .darkGray : .white }
    
    static let grayColor = UIColor { $0.userInterfaceStyle == .dark ? .grayColr : .grayColr }
    
    static let darkmodegrayandwhite = UIColor { $0.userInterfaceStyle == .dark ? .searchbartextcolor : .appWhiteColor }
    
    static let refreshdark = UIColor { $0.userInterfaceStyle == .dark ? .appWhiteColor : .primaryColor }
    
    static let darkmodewhiteandgray = UIColor { $0.userInterfaceStyle == .dark ? .appWhiteColor : .lightGray }
    
    static let backGray = UIColor { $0.userInterfaceStyle == .dark ? .lightGray : .black }

    static let darkModeToast = UIColor { $0.userInterfaceStyle == .dark ? .lightGray : .appBlackColor.withAlphaComponent(0.75) }
    
    static let darkModeToastBackground = UIColor { $0.userInterfaceStyle == .dark ? UIColor.white.withAlphaComponent(0.8) : UIColor.black.withAlphaComponent(0.75) }
    
    static let darkModeTextToast = UIColor { $0.userInterfaceStyle == .dark ? .black : .white }

    static let darkModeCard = UIColor { $0.userInterfaceStyle == .dark ? .gray : .white }
    
    static let darkWhiteColor = UIColor { $0.userInterfaceStyle == .dark ? .white : .black }
}
