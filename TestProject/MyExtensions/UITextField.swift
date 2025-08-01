//
//  UITextField.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 01/08/25.
//

import UIKit

extension UITextField {

    func obtainPlaceholderColor(_ color: UIColor) {
        let placeholderText = NSAttributedString(string: self.placeholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: color])
        self.attributedPlaceholder = placeholderText
    }
}

