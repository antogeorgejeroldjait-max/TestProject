//
//  NotificationView.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 30/07/25.
//

import Foundation
import UIKit

class NotificationView : UIView {
    
    static let reuseIdentifier = "NotiCollectionView"
    
    private let notiItem : [(name : String, image : String)] = [
        ("Mango", "1"),
        ("Kiwi", "2"),
    ]
    
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumInteritemSpacing = 10
        layout.minimumLineSpacing = 10
        layout.sectionInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.delegate = self
        cv.dataSource = self
        cv.translatesAutoresizingMaskIntoConstraints = false
        cv.showsVerticalScrollIndicator = false
        cv.backgroundColor = .clear
        cv.register(NotiCollectionView.self, forCellWithReuseIdentifier: NotificationView.reuseIdentifier)
        return cv
    }()
    
    override init(frame: CGRect) {
            super.init(frame: frame)
        setUpView()
        }

        required init?(coder: NSCoder) {
            super.init(coder: coder)
            setUpView()
        }
    
    private func setUpView()  {
        
        addSubview(collectionView)
        
        NSLayoutConstraint.activate([
            
            collectionView.topAnchor.constraint(equalTo: topAnchor),
            collectionView.bottomAnchor.constraint(equalTo: bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])
    }
}


extension NotificationView : UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return notiItem.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "NotiCollectionView", for: indexPath) as? NotiCollectionView else{
            return UICollectionViewCell()
        }
        let notifiItem = notiItem[indexPath.item]
        cell.notifiImage.image = UIImage(named: notifiItem.image )
        cell.notificationText.text = notifiItem.name
        cell.backgroundColor = .purple.withAlphaComponent(0.3)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = (collectionView.frame.width - 20) / 1 // Adjust according to spacing
        return CGSize(width: width, height: 250)
    }

    
    
}
