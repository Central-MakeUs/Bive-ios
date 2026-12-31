//
//  AuthRepository.swift
//  Bive
//
//  Created by yundal on 12/31/26.
//

protocol AuthRepository {
    func login(provider: SocialLoginProvider, credential: String) async throws
}
