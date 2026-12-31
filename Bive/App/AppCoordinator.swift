//
//  AppCoordinator.swift
//  Bive
//
//  Created by mac on 12/29/26.
//

import UIKit

enum AppFlow {
    case onboarding
    case main
}

final class AppCoordinator: Coordinator {
    var childCoordinators: [Coordinator] = []
    
    // BottomSheet의 경우 nil임
    var navigationController: UINavigationController?
    
    private weak var window: UIWindow?
    private var didStart = false
    
    init(window: UIWindow) {
        self.window = window
        self.navigationController = UINavigationController()
    }
    
    func start() {
        guard didStart == false else { return }
        guard let window else { return }
        didStart = true
        
        navigationController?.setNavigationBarHidden(true, animated: false)
        navigationController?.setViewControllers([TestViewController()], animated: true)
        window.rootViewController = TestViewController()
        
        showMainTabFlow()
        
        window.makeKeyAndVisible()
        
        // BASE-URL
        // dev, prod
        
    }
}


// MARK: - Logic

extension AppCoordinator {
    
    private func showMainTabFlow() {
        let BiveTabBarCoordinator = BiveTabBarCoordinator()
    }
}

import SnapKit

final class TestViewController: UIViewController {
    
    let view2 = SocialButtonView()
    
    override func viewDidLoad() {
        view.addSubview(view2)
        view.backgroundColor = .blue
        
        view2.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
    }
}
