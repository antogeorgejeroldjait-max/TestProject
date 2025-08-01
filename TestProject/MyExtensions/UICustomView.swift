//
//  UICustomView.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 29/07/25.
//

import Foundation
import UIKit

//class createView {
//    static func setView(backgroundColor : UIColor, cornerRadius : CGFloat, borderColor : UIColor, borderWidth : CGFloat) -> UIView {
//        let view = UIView()
//        view.backgroundColor = backgroundColor
//        view.layer.cornerRadius = cornerRadius
//        view.layer.borderColor = borderColor.cgColor
//        view.layer.borderWidth = borderWidth
//        return view
//    }
//    
//}

// Helper class (if not already defined)
class CreateView {
    static func setView(
        backgroundColor: UIColor,
        cornerRadius: CGFloat,
        borderColor: UIColor,
        borderWidth: CGFloat
    ) -> UIView {
        let view = UIView()
        view.backgroundColor = backgroundColor
        view.layer.cornerRadius = cornerRadius
        view.layer.borderColor = borderColor.cgColor
        view.layer.borderWidth = borderWidth
        return view
    }
}



class UIViews {
    
//    func addSubviews(_ views: UIView...){
//        views.forEach({addSubview($0)})
//    }
    
}
