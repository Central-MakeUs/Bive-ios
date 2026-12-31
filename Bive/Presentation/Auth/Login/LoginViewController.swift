//
//  LoginViewController.swift
//  Bive
//
//  Created by mac on 12/29/26.
//

import UIKit

final class LoginViewController: UIViewController {
    private let loginView = LoginView()
    private let loginService: any SocialLoginService
    private let authRepository: any AuthRepository
    private let onLoginSuccess: () -> Void
    private var loginTask: Task<Void, Never>?

    init(
        loginService: any SocialLoginService,
        authRepository: any AuthRepository,
        onLoginSuccess: @escaping () -> Void
    ) {
        self.loginService = loginService
        self.authRepository = authRepository
        self.onLoginSuccess = onLoginSuccess
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    deinit {
        loginTask?.cancel()
    }

    override func loadView() {
        view = loginView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        let loginAction = UIAction { [weak self] _ in
            self?.login()
        }
        loginView.kakaoLoginButton.addAction(loginAction, for: .touchUpInside)
    }

    private func showLoginError(_ message: String) {
        let alert = UIAlertController(title: "로그인 실패", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "확인", style: .default))
        present(alert, animated: true)
    }
}

// MARK: - Business Logic

private extension LoginViewController {
    func login() {
        guard loginTask == nil else { return }
        loginView.setLoading(true)

        loginTask = Task { [weak self, loginService, authRepository] in
            defer {
                self?.loginView.setLoading(false)
                self?.loginTask = nil
            }

            do {
                let credential = try await loginService.login()
                try Task.checkCancellation()
                try await authRepository.login(provider: loginService.provider, credential: credential)
                guard !Task.isCancelled else { return }
                self?.onLoginSuccess()
            } catch SocialLoginError.cancelled, NetworkError.cancel, is CancellationError {
                return
            } catch let error as SocialLoginError {
                let message = error == .timeout
                    ? "카카오 인증 시간이 초과됐어요. 다시 시도해 주세요."
                    : "카카오 인증에 실패했어요. 다시 시도해 주세요."
                self?.showLoginError(message)
            } catch {
                self?.showLoginError(error.localizedDescription)
            }
        }
    }
}
