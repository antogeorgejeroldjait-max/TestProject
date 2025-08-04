//
//  CartViewController.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 29/07/25.
//

import Foundation
import UIKit
import Lottie
import Kingfisher

class CartViewController : BaseViewController {
    
    private var loadingView: LottieAnimationView?
    
//    var homevc : HomeViewController?
    var network = NewsApiService()
    var articles: [Article] = []
    
    private lazy var cartTableView: UITableView = {
        let tv = UITableView()
        tv.translatesAutoresizingMaskIntoConstraints = false
        tv.register(NewsCell.self, forCellReuseIdentifier: NewsCell.reuseIdentifier)
        return tv
    }()

    
    private lazy var customNavBar: UIView = {
        CustomNavigationBar.setup(
            on: view, top: 20,
            title: "Cart", alignment: .center
        ) { [weak self] in
            self?.smartDismissOrPop()
        }
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        hideNaviBackButton()
        
        view.backgroundColor = .systemBackground
            setUptableView()
            getResponse()
    }
    
    private func setUptableView(){
        
        view.addSubview(cartTableView)
        cartTableView.delegate = self
        cartTableView.dataSource = self
        
//        self.cartTableView.reloadData()

        
        // Layout constraints (full screen)
        NSLayoutConstraint.activate([
            cartTableView.topAnchor.constraint(equalTo: customNavBar.bottomAnchor),
            cartTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            cartTableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            cartTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        
            
            // Simulate loading completion after 2 seconds
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                self.hideLoadingIndicator()
            }
    }
    
    func getResponse() {
        showLoadingIndicator()
        
        network.fetchTopHeadlines { [weak self] response in
            DispatchQueue.main.async {
                guard let self = self else { return }

                if let articles = response?.articles {
                    self.hideLoadingIndicator()
                    self.articles = articles
                    self.cartTableView.reloadData()
                } else {
                    print("🚫 Failed to load articles")
                    self.showLoadingIndicator()
                }
            }
        }
    }


}

extension CartViewController : UITableViewDelegate, UITableViewDataSource {
    
    func willDisplay(_ tableView: UITableView, cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        let animator = TableScrollAnimator(
            duration: 0.2,
            delay: 0.2,
            damping: 2,
            velocity: 2,
            animationOptions: .curveEaseInOut
        )
        animator.animate(cell: cell, in: tableView)
    }
    
    // Number of rows equals number of articles
       func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
           return articles.count
       }
       
       // Configure each cell with article title
       func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

           guard let cell = tableView.dequeueReusableCell(withIdentifier: NewsCell.reuseIdentifier, for: indexPath) as? NewsCell else {
               return UITableViewCell()
           }
           let article = articles[indexPath.row]
           cell.configure(with: article)  // ✅ Properly configures your custom cell
           cell.titleLabel.text = article.title
           
           if let urlString = article.urlToImage, let url = URL(string: urlString){
               cell.thumbnailImageView.kf.setImage(with: url)
           }else{
               cell.thumbnailImageView.image = UIImage(named: article.urlToImage ?? "")
           }
           
           cell.accessoryType = .disclosureIndicator
           
           return cell
       }
       
       // Optionally, when tapped show article URL in Safari
       func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
           let article = articles[indexPath.row]
           if let url = URL(string: article.url) {
               UIApplication.shared.open(url)
           }
           tableView.deselectRow(at: indexPath, animated: true)
       }
}


extension CartViewController{
    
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

