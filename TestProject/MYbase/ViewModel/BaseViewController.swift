//
//  BaseViewController.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 29/07/25.
//

import Foundation
import UIKit

class BaseViewController: UIViewController, UITextFieldDelegate{
    
    var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 8
        layout.minimumInteritemSpacing = 8
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
        return collectionView
    }()
    
    var tableView: UITableView = {
        let tableView = UITableView()
        tableView.showsVerticalScrollIndicator = false
        tableView.separatorStyle = .none
        tableView.backgroundColor = .systemBackground
        return tableView
    }()
    
    lazy var refreshControl: UIRefreshControl = {
        let refreshControl = UIRefreshControl()
        refreshControl.addTarget(self, action: #selector(handleRefresh(_:)), for: .valueChanged)
        refreshControl.tintColor = .blue
        return refreshControl
    }()
    
    func createViews(backgroundColor: UIColor) -> UIView {
        let view = UIView()
        view.backgroundColor = backgroundColor
        return view
    }
    
    lazy var layoutView: UIView = {
        return createViews(backgroundColor: .systemBackground)
    }()
    
    
    func hideNaviBackButton() {
        
        self.navigationController?.setNavigationBarHidden(true, animated: false)
        self.navigationItem.hidesBackButton = true
    }

    
    func smartDismissOrPop(animated: Bool = true, dismissAllPresented: Bool = false) {
        DispatchQueue.main.async {
            if dismissAllPresented {
                var rootVC: UIViewController = self
                while let parent = rootVC.presentingViewController {
                    rootVC = parent
                }
                rootVC.dismiss(animated: animated)
                print("🔥 DISMISSED ALL from \(type(of: rootVC))")
                return
            }

            if let nav = self.navigationController, nav.viewControllers.first != self {
                nav.popViewController(animated: animated)
                print("🔥 POPPED \(type(of: self))")
            } else if self.presentingViewController != nil {
                self.dismiss(animated: animated)
                print("🔥 DISMISSED \(type(of: self))")
            } else {
                print("⚠️ Cannot pop or dismiss: \(type(of: self)) is root or has no presenting VC")
            }
        }
    }
    
   
    
}
    extension BaseViewController {
        @objc func handleRefresh(_ refreshControl: UIRefreshControl) {
            reloadData()
        }
        func reloadData() {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                self.tableView.reloadData()
                self.refreshControl.endRefreshing()
            }
        }
        
        
    }

