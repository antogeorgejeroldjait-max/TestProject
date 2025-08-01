//
//  ProfileTableVIew.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 01/08/25.
//

import Foundation
import UIKit

class ProfileTableView : UIView {
    
    
    lazy var tableArray: [(firstImage: UIImage, text: String, secondImage: UIImage)] = [
        (firstImage: UIImage(systemName: "lock.fill")!, text: "Privacy and Policy", secondImage: UIImage(systemName: "chevron.down")!),
        (firstImage: UIImage(systemName: "gear")!, text: "Settings", secondImage: UIImage(systemName: "chevron.down")!),
        (firstImage: UIImage(systemName: "arrow.right.square")!, text: "Logout", secondImage: UIImage(systemName: "chevron.down")!)
    ]


    
    lazy var profileTableView : UITableView = {
        var tv = UITableView()
        tv.translatesAutoresizingMaskIntoConstraints = false
        tv.separatorStyle = .none
        tv.register(ProfileCell.self, forCellReuseIdentifier: ProfileCell.reuseIdentifiers)
        return tv
    }()
    
    
    override init(frame: CGRect) {
            super.init(frame: frame)
        setUpView()
        }

        required init?(coder: NSCoder) {
            super.init(coder: coder)
            setUpView()
        }
    
    func setUpView() {
        
        addSubview(profileTableView)
        
        profileTableView.dataSource = self
        profileTableView.delegate = self
        
        NSLayoutConstraint.activate([
            
            profileTableView.topAnchor.constraint(equalTo: topAnchor),
            profileTableView.leadingAnchor.constraint(equalTo: leadingAnchor),
            profileTableView.trailingAnchor.constraint(equalTo: trailingAnchor),
            profileTableView.bottomAnchor.constraint(equalTo: bottomAnchor)
            
            
        ])
    }
    
}

extension ProfileTableView: UITableViewDataSource, UITableViewDelegate {

    func numberOfSections(in tableView: UITableView) -> Int {
        return tableArray.count
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60
    }

    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return 8
    }

    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        let spacer = UIView()
        spacer.backgroundColor = .clear
        return spacer
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: ProfileCell.reuseIdentifiers, for: indexPath) as? ProfileCell else {
            return UITableViewCell()
        }

        let array = tableArray[indexPath.section]
        cell.tvFirstImage.image = array.firstImage
        cell.tvText.text = array.text
        cell.tvSecondImage.image = array.secondImage
        cell.selectionStyle = .none


        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        print("Tapped: \(tableArray[indexPath.section].text)")
    }

}
