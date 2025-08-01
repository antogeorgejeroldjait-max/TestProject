//
//  FooterTabBarView.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 29/07/25.
//

import Foundation
import UIKit

class FooterTabBarView: UIView {
    
    lazy var backgroundView = CreateView.setView(backgroundColor: .systemBackground, cornerRadius: 8, borderColor: .black, borderWidth: 1)
    
    
    lazy var tabEntryStackView: FooterTabBarView = {
        var stack = FooterTabBarView()
        return stack
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addView()
        addConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func addView(){
        addSubview(backgroundView)
        backgroundView.addSubview(tabEntryStackView)
    }
    
    func addConstraints(){
        
        NSLayoutConstraint.activate([
        
        backgroundView.topAnchor.constraint(equalTo: self.topAnchor),
        backgroundView.leadingAnchor.constraint(equalTo: self.leadingAnchor),
        backgroundView.trailingAnchor.constraint(equalTo: self.trailingAnchor),
        backgroundView.bottomAnchor.constraint(equalTo: self.bottomAnchor),
        
        tabEntryStackView.topAnchor.constraint(equalTo: backgroundView.topAnchor),
        tabEntryStackView.leadingAnchor.constraint(equalTo: backgroundView.leadingAnchor),
        tabEntryStackView.trailingAnchor.constraint(equalTo: backgroundView.trailingAnchor),
        tabEntryStackView.heightAnchor.constraint(equalToConstant: 50)
        
        ])
    }
}
