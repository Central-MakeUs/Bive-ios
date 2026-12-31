//
//  LoginView.swift
//  Bive
//
//  Created by mac on 12/29/26.
//

import UIKit
import SnapKit

final class LoginView: BaseView {
    let kakaoLoginButton = SocialButtonView(title: "카카오 로그인")

    override func setHierachy() {
        addSubview(kakaoLoginButton)
    }
    
    override func setLayout() {
        kakaoLoginButton.snp.makeConstraints {
            $0.horizontalEdges.equalToSuperview().inset(20)
            $0.bottom.equalTo(safeAreaLayoutGuide).inset(40)
        }
    }
    
    override func setUI() {
        backgroundColor = .systemBackground
        kakaoLoginButton.configuration?.baseBackgroundColor = UIColor(red: 1, green: 229 / 255, blue: 0, alpha: 1)
        kakaoLoginButton.configuration?.baseForegroundColor = .black
    }

    func setLoading(_ isLoading: Bool) {
        kakaoLoginButton.isEnabled = !isLoading
        kakaoLoginButton.configuration?.showsActivityIndicator = isLoading
    }
}
