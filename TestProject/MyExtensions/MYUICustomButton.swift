//
//  UICustomButton.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 29/07/25.
//

import Foundation
import UIKit

class CreateButton {
    @discardableResult
    static func sdetButton(
        backgroundColor: UIColor,
        tintColor: UIColor,
        text: String?,
        font:UIFont,
        borderColor: UIColor,
        setImage: UIImage?,
        cornerRadius: CGFloat
    ) -> UIButton {
        let button = UIButton()
        button.backgroundColor = backgroundColor
        button.tintColor = tintColor
        button.setTitle(text, for: .normal)
        button.buttonTitleFont = font

        if let image = setImage {
            button.setImage(image, for: .normal)
        }

        button.layer.borderColor = borderColor.cgColor
        button.layer.cornerRadius = cornerRadius
        button.clipsToBounds = true
        return button
    }
}

class CreateButtonWithIcon {
    @discardableResult
    static func setIconButton(
        backgroundColor: UIColor,
        tintColor: UIColor,
        text: String?,
        borderColor: UIColor,
        image: UIImage?,
        cornerRadius: CGFloat,
        imagePadding: CGFloat = 8
    ) -> UIButton {
        let button = UIButton(type: .system)
        button.backgroundColor = backgroundColor
        button.tintColor = tintColor
        button.setTitle(text, for: .normal)

        if let icon = image {
            button.setImage(icon, for: .normal)
        }

        button.layer.borderColor = borderColor.cgColor
        button.layer.borderWidth = 1 // or any value you prefer
        button.layer.cornerRadius = cornerRadius
        button.clipsToBounds = true

        button.semanticContentAttribute = .forceLeftToRight
        button.imageEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: imagePadding)
        button.titleEdgeInsets = UIEdgeInsets(top: 0, left: imagePadding, bottom: 0, right: 0)
        button.contentEdgeInsets = UIEdgeInsets(top: 8, left: 12, bottom: 8, right: 12)


        return button
    }
}

class CreateCheckbox {
    @discardableResult
    static func setCheckbox(
        isChecked: Bool = false,
        size: CGFloat = 24,
        cornerRadius: CGFloat = 4,
        tintColor: UIColor = .systemBlue,
        backgroundColor: UIColor = .clear,
        checkedImageName: String = "checkmark.square.fill",
        uncheckedImageName: String = "square"
    ) -> UIButton {
        let checkbox = UIButton(type: .system)
        checkbox.translatesAutoresizingMaskIntoConstraints = false
        checkbox.tintColor = tintColor
        checkbox.backgroundColor = backgroundColor
        checkbox.layer.cornerRadius = cornerRadius
        checkbox.clipsToBounds = true

        let imageName = isChecked ? checkedImageName : uncheckedImageName
        checkbox.setImage(UIImage(systemName: imageName), for: .normal)

        NSLayoutConstraint.activate([
            checkbox.widthAnchor.constraint(equalToConstant: size),
            checkbox.heightAnchor.constraint(equalToConstant: size)
        ])

        return checkbox
    }
}
