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
        
        let service = "\(Bundle.main.bundleIdentifier ?? "Bive").auth"
        let repository = AuthRepositoryImpl(
            networkManager: NetworkManager(),
            tokenStore: KeychainTokenStore(service: service)
        )
        let login = LoginViewController(loginService: KakaoLoginService(), authRepository: repository) { [weak self] in
            self?.showMainTabFlow()
        }

        navigationController?.setNavigationBarHidden(true, animated: false)
        navigationController?.setViewControllers([login], animated: false)
        window.rootViewController = navigationController
        window.makeKeyAndVisible()
    }
}


// MARK: - Logic

extension AppCoordinator {
    
    private func showMainTabFlow() {
        guard let navigationController else { return }
        let coordinator = BiveTabBarCoordinator(navigationController: navigationController)
        childCoordinators.append(coordinator)
        coordinator.start()
    }
}
