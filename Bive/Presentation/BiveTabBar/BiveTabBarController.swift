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
        super.viewDidLoad()
        aViewController.view.backgroundColor = .white
        aViewController.tabBarItem = UITabBarItem(title: "홈", image: UIImage(systemName: "house"), tag: 0)
        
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
