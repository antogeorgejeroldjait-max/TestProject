//
//  ProfileViewController.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 29/07/25.
//

import Foundation
import UIKit

class ProfileViewController : BaseViewController {
    
    
    lazy var profileNameView : ProfileNameView = {
        var view = ProfileNameView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .white
        return view
    }()
    
    
    lazy var profileTable : ProfileTableView = {
        var tv = ProfileTableView()
        tv.translatesAutoresizingMaskIntoConstraints = false
        return tv
    }()
    
    
    private lazy var customNavBar: UIView = {
        CustomNavigationBar.setup(
            on: view, top: 20,
            title: "Profile", alignment: .center
        ) { [weak self] in
            self?.smartDismissOrPop()
        }
    }()
    
    
    lazy var containerViews = CreateView.setView(backgroundColor: .white, cornerRadius: 5, borderColor: .black, borderWidth: 1)
    
    lazy var ProfileImage = createImage.createImageView(contentMode: .scaleAspectFit, tintColor: .darkGray, systemImageName: "person.circle", assetImageName: nil, cornerRadius: 4, backgroundColor: .clear, size: CGSize(width: 150, height: 150))
        
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white
        
        hideNaviBackButton()
        
        containerViews.translatesAutoresizingMaskIntoConstraints = false
        ProfileImage.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(containerViews)
        containerViews.addSubview(ProfileImage)
        containerViews.addSubview(profileNameView)
        containerViews.addSubview(profileTable)
        
        // Recommended if you want fixed height
        NSLayoutConstraint.activate([
            containerViews.topAnchor.constraint(equalTo: customNavBar.topAnchor),
            containerViews.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            containerViews.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            containerViews.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            ProfileImage.topAnchor.constraint(equalTo: customNavBar.bottomAnchor, constant: 10),
            ProfileImage.leadingAnchor.constraint(equalTo: containerViews.leadingAnchor),
            ProfileImage.trailingAnchor.constraint(equalTo: containerViews.trailingAnchor),
            ProfileImage.heightAnchor.constraint(equalToConstant: 150),
            
            profileNameView.topAnchor.constraint(equalTo: ProfileImage.bottomAnchor, constant: 10),
            profileNameView.leadingAnchor.constraint(equalTo: containerViews.leadingAnchor, constant: 10),
            profileNameView.trailingAnchor.constraint(equalTo: containerViews.trailingAnchor, constant: -10),
            profileNameView.heightAnchor.constraint(equalToConstant: 80),
            
            profileTable.topAnchor.constraint(equalTo: profileNameView.bottomAnchor, constant: 10),
            profileTable.leadingAnchor.constraint(equalTo: containerViews.leadingAnchor, constant: 10),
            profileTable.trailingAnchor.constraint(equalTo: containerViews.trailingAnchor, constant: -10),
            profileTable.heightAnchor.constraint(equalToConstant: 200)
        ])
    }
}
