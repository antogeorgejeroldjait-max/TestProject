//
//  CartViewController.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 29/07/25.
//

import Foundation
import UIKit
import Lottie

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
        
        view.addSubview(tableView)
        tableView.delegate = self
        tableView.dataSource = self
        
        // Layout constraints (full screen)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: customNavBar.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        
        showLoadingIndicator()
            
            // Simulate loading completion after 2 seconds
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                self.hideLoadingIndicator()
            }
    }
    
        func getResponse() {
                network.fetchTopHeadlines { [weak self] response in
                    DispatchQueue.main.async {
                        guard let self = self else { return }
                        if let articles = response?.articles {
                            self.articles = articles
                            self.tableView.reloadData()
                        } else {
                            print ("is not working")
                        }
                        
                    }
                }
            }

}

extension CartViewController : UITableViewDelegate, UITableViewDataSource {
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
           cell.thumbnailImageView.image = UIImage(named: article.urlToImage ?? "")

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

