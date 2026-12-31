//
//  SocialLoginService.swift
//  Bive
//
//  Created by yundal on 12/31/26.
//

@MainActor
protocol SocialLoginService {
    
    var provider: SocialLoginProvider { get }

    func login() async throws(SocialLoginError) -> String
}


// MARK: - Enum

enum SocialLoginProvider: String {
    case kakao
}

enum SocialLoginError: Error, Equatable {
    case cancelled
    case alreadyInProgress
    case invalidCredential
    case timeout
    case authenticationFailed
}
