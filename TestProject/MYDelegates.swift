//
//  MYDelegates.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 29/07/25.
//

import Foundation
import UIKit

//protocol DidUpdateSelectedTabbarDelegate: NSObject{
//    func selectTab(_ tab: FooterTabViewItems)
//    var footerStack: FooterTabStackView? { get }
//}
protocol HomeHeaderViewDelegate: AnyObject {
    func didTapProfileButton()
    func didTapCartButton()
    func didTapNotificationButton()
    func didTapSettingButton()
}


protocol SendGridEndpoint {
    var path: String { get }
}

protocol CarSpaEndpoint {
    var path: String { get }
}

protocol JsonFileEndpoint {
    var path: String { get }
}

protocol TwilioEndpoint {
    var path: String { get }
}
