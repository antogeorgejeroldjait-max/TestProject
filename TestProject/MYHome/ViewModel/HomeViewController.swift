//
//  HomeViewController.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 29/07/25.
//

import Foundation
import UIKit
import Lottie

class HomeViewController: UIViewController {
    
    var collectionView: UICollectionView!
    private var loadingView: LottieAnimationView?

    
    let fruit: [(name: String, image: String)] = [
        ("Apple", "1"),
        ("Banana", "2"),
        ("Cherry", "3"),
        ("Grapes", "bolt.fill"),
        ("Orange", "sun.max.fill"),
        ("Strawberry", "star.fill"),
        ("Watermelon", "moon.fill")
    ]
    
    lazy var homeHeaderView: HomeHeaderView = {
        let view = HomeHeaderView()
        return view
    }()
    
    lazy var searchBar: SearchInputFieldsView = {
        let view = SearchInputFieldsView()
        return view
    }()
    
    lazy var topView: UIView = {
        let view = CreateView.setView(
            backgroundColor: .blue.withAlphaComponent(0.5),
            cornerRadius: 0,
            borderColor: .white,
            borderWidth: 2
        )
        return view
    }()
    
    lazy var bottomGirdView: BottomGridView = {
        var view = BottomGridView()
        view.backgroundColor = .green.withAlphaComponent(0.3)
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        // ✅ Dismiss keyboard on outside tap
          let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
          tapGesture.cancelsTouchesInView = false
          view.addGestureRecognizer(tapGesture)
        
        homeHeaderView.delegate = self
        
        view.backgroundColor = .white //
        
            
            // Simulate loading completion after 2 seconds
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                self.hideLoadingIndicator()
            }
        
        
//        // ScrollView
//        let scrollView = UIScrollView()
//        scrollView.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(scrollView)
//        
//        // Allow content under the notch
//        self.edgesForExtendedLayout = [.top, .bottom]
//        scrollView.contentInsetAdjustmentBehavior = .never


//        
//        let contentView = UIView()
//        contentView.translatesAutoresizingMaskIntoConstraints = false
//        scrollView.addSubview(contentView)
//
//        
////        NSLayoutConstraint.activate([
//                scrollView.topAnchor.constraint(equalTo: view.topAnchor),
//                scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
//                scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
//                scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
//
//                contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
//                contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
//                contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
//                contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
//                contentView.widthAnchor.constraint(equalTo: view.widthAnchor) // 👈 Required!
//            ])
        
        
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumInteritemSpacing = 5
        layout.minimumLineSpacing = 20
        layout.sectionInset = UIEdgeInsets(top: 20, left: 16, bottom: 20, right: 16) // Padding around the section

        self.collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(CollectionViewCell.self, forCellWithReuseIdentifier: "CollectionViewCell")
        view.addSubview(collectionView)
        
        view.backgroundColor = .white
        
        view.addSubview(topView)
//        view.addSubview(homeImage)
        view.addSubview(bottomGirdView)
        topView.addSubview(homeHeaderView)
        topView.addSubview(searchBar)
        
        
        
        topView.translatesAutoresizingMaskIntoConstraints = false
        homeHeaderView.translatesAutoresizingMaskIntoConstraints = false
        searchBar.translatesAutoresizingMaskIntoConstraints = false
//        homeImage.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            topView.topAnchor.constraint(equalTo: view.topAnchor, constant: -5),
            topView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: -5),
            topView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 5),
            topView.heightAnchor.constraint(equalToConstant: 250),

            homeHeaderView.topAnchor.constraint(equalTo: topView.topAnchor, constant: 70),
            homeHeaderView.leadingAnchor.constraint(equalTo: topView.leadingAnchor, constant: 10),
            homeHeaderView.trailingAnchor.constraint(equalTo: topView.trailingAnchor, constant: -10),
            homeHeaderView.heightAnchor.constraint(equalToConstant: 100),

            searchBar.topAnchor.constraint(equalTo: homeHeaderView.bottomAnchor, constant: 10),
            searchBar.leadingAnchor.constraint(equalTo: topView.leadingAnchor, constant: 10),
            searchBar.trailingAnchor.constraint(equalTo: topView.trailingAnchor, constant: -10),
            searchBar.heightAnchor.constraint(equalToConstant: 50),

            collectionView.topAnchor.constraint(equalTo: topView.bottomAnchor, constant: 10),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            collectionView.heightAnchor.constraint(equalToConstant: 100),

//            homeImage.topAnchor.constraint(equalTo: collectionView.bottomAnchor, constant: 10),
//            homeImage.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
//            homeImage.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
//            homeImage.heightAnchor.constraint(equalToConstant: 170),

            bottomGirdView.topAnchor.constraint(equalTo: collectionView.bottomAnchor, constant: 10),
            bottomGirdView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            bottomGirdView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            bottomGirdView.heightAnchor.constraint(equalToConstant: 300),

            // ✅ Important for scrolling
            bottomGirdView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -20)
        ])

    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        showLoadingIndicator()
    }
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }

    
    func pushController(_ viewController: UIViewController, animated: Bool! = true){
        DispatchQueue.main.async {
            self.navigationController?.pushViewController(viewController, animated: animated)
        }
    }
    
    @objc func cartTapped(){
//        let vc = CartViewController()
//        vc.homevc = self  // ✅ inject self reference
//        self.pushController(vc)  // ✅ use the same instance
        self.pushController(CartViewController())
    }
    
    @objc func notificationTapped(){
        self.pushController(NotificationViewController())
    }
    
    @objc func settingTapped(){
        self.pushController(SettingViewController())
    }
    
    @objc func profileTapped(){
        self.pushController(ProfileViewController())
    }
}

extension HomeViewController : UICollectionViewDelegate, UICollectionViewDataSource ,UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return fruit.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CollectionViewCell", for: indexPath) as? CollectionViewCell else{
            return UICollectionViewCell()
        }
        let fruit = fruit[indexPath.item]
        cell.nameLabel.text = fruit.name
//        cell.imageView.image = UIImage(named: fruit.image )
        if let image = UIImage(named: fruit.image) {
            cell.imageView.image = image
        } else {
            cell.imageView.image = UIImage(systemName: fruit.image)
        }

        
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout
        collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 80, height: 90)
    }

    
    
}


extension HomeViewController: HomeHeaderViewDelegate{
    func didTapProfileButton() {
        profileTapped()
    }
    
    func didTapCartButton() {
        cartTapped()
    }
    
    func didTapSettingButton() {
        settingTapped()
    }
    
    func didTapNotificationButton() {
        notificationTapped()
    }
    
    
}


extension HomeViewController{
    
    func showLoadingIndicator() {
        let animation = LottieAnimation.named("Run_cycle")
        let animationView = LottieAnimationView(animation: animation)
        animationView.translatesAutoresizingMaskIntoConstraints = false
        animationView.loopMode = .loop
        animationView.contentMode = .scaleAspectFit
        animationView.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        
        view.addSubview(animationView)
        NSLayoutConstraint.activate([
            animationView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            animationView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            animationView.widthAnchor.constraint(equalToConstant: 150),
            animationView.heightAnchor.constraint(equalToConstant: 150)
        ])
        animationView.play()
        loadingView = animationView
    }

    func hideLoadingIndicator() {
        loadingView?.stop()
        loadingView?.removeFromSuperview()
        loadingView = nil
    }
}
