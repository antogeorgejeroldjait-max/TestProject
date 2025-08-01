//
//  NotificationViewController.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 29/07/25.
//

import Foundation
import UIKit

class NotificationViewController: BaseViewController {

    lazy var notifiView: NotificationView = {
        var view = NotificationView()
//        view.backgroundColor = .blue.withAlphaComponent(0.4)
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var customNavBar: UIView = {
        CustomNavigationBar.setup(
            on: view, top: 20,
            title: "Notification", alignment: .center
        ) { [weak self] in
            self?.smartDismissOrPop()
        }
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        hideNaviBackButton()
        view.backgroundColor = .white
            
        view.addSubview(notifiView)
        
        // Recommended if you want fixed height
        NSLayoutConstraint.activate([
            notifiView.topAnchor.constraint(equalTo: customNavBar.topAnchor, constant: 10),
            notifiView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            notifiView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            notifiView.heightAnchor.constraint(equalToConstant: 600)
        ])

        
    }
    
    
}
    

