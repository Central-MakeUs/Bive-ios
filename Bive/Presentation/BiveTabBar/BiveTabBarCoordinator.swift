//
//  BiveTabBarCoordinator.swift
//  Bive
//
//  Created by mac on 12/29/26.
//

import UIKit

final class BiveTabBarCoordinator: Coordinator {
    
    var childCoordinators: [Coordinator] = []
    
    let navigationController: UINavigationController?

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    func start() {
        navigationController?.setViewControllers([BiveTabBarController()], animated: false)
    }
}
