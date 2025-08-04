//
//  TableScrollAnimator.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 04/08/25.
//

import UIKit

struct TableScrollAnimator {
    let duration: TimeInterval
    let delay: TimeInterval
    let damping: CGFloat
    let velocity: CGFloat
    let animationOptions: UIView.AnimationOptions
    
    func animate(cell: UITableViewCell, in view: UITableView) {
        cell.transform = CGAffineTransform(translationX: -view.bounds.width, y: 0)
        UIView.animate(
            withDuration: duration,
            delay: delay,
            usingSpringWithDamping: damping,
            initialSpringVelocity: velocity,
            options: animationOptions,
            animations: {
                cell.transform = CGAffineTransform.identity
            },
            completion: nil
        )
    }
}
