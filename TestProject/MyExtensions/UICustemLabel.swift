//
//  UICustemLabel.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 29/07/25.
//

import Foundation
import UIKit


class createLable{
    static func setLable(text : String, textColor : UIColor, font : UIFont, backgroundColor : UIColor, textAlignmet : NSTextAlignment, noOfLines : Int, cornerRadius : CGFloat) -> UILabel{
        
        let lable = UILabel()
        lable.text = text
        lable.textColor = textColor
        lable.font = font
        lable.backgroundColor = backgroundColor
        lable.textAlignment = textAlignmet
        lable.numberOfLines = noOfLines
        lable.layer.cornerRadius = cornerRadius
        lable.clipsToBounds = true
        return lable
        
    }
}

class CreateLabel {
    static func setLabel(font: UIFont, textColor: UIColor = .black, textAlignment: NSTextAlignment = .left, text: String? = nil, noofLines: Int = 0) -> UILabel {
        let label = UILabel()
        label.font = font
        label.textColor = textColor
        label.sizeToFit()
        label.textAlignment = textAlignment
        label.text = text
        label.numberOfLines = noofLines
        return label
    }
}

//extension UILabel {
//    
//    public func setInlineImageWithText(title: String, buttonImage: UIImage, font: UIFont = .systemFont(ofSize: 15)) {
//        let attributedString = NSMutableAttributedString()
//
//        let imageAttachment = NSTextAttachment()
//        imageAttachment.image = buttonImage
//
//        let imageSize: CGFloat = 18
//        let offsetY = (font.capHeight - imageSize) / 2
//        imageAttachment.bounds = CGRect(x: 0, y: offsetY, width: imageSize, height: imageSize)
//
//        let imageString = NSAttributedString(attachment: imageAttachment)
//        let textString = NSAttributedString(string: " \(title)", attributes: [
//            .font: font
//        ])
//
//        attributedString.append(imageString)
//        attributedString.append(textString)
//
//        self.numberOfLines = 0
//        self.attributedText = attributedString
//    }
//}


extension UILabel {
    func setText(_ text: String?) {
        self.text = text
    }
}

