//
//  BiveTabBarController.swift
//  Bive
//
//  Created by mac on 12/29/26.
//

import UIKit

final class BiveTabBarController: UITabBarController {
    
    let aViewController = UIViewController()
    
    override func viewDidLoad() {
        aViewController.view.backgroundColor = .red
        aViewController.tabBarItem = UITabBarItem(title: "홈", image: UIImage(systemName: "home"), tag: 0)
        
        self.setViewControllers([aViewController], animated: true)
    }
}


fileprivate extension BiveTabBarCase {
    
    var symbolName: UIImage {
        switch self {
        case .home:
            return UIImage()
        case .likes:
            return UIImage()
        case .profile:
            return UIImage()
        }
    }
}
