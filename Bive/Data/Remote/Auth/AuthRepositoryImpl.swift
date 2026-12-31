//
//  AuthRepositoryImpl.swift
//  Bive
//
//  Created by yundal on 12/31/26.
//

import Foundation

final class AuthRepositoryImpl: AuthRepository {
    private let networkManager: NetworkManager
    private let tokenStore: any TokenStoring

    init(networkManager: NetworkManager, tokenStore: any TokenStoring) {
        self.networkManager = networkManager
        self.tokenStore = tokenStore
    }

    func login(provider: SocialLoginProvider, credential: String) async throws {
        let credential = credential.trimmingCharacters(
            in: .whitespacesAndNewlines
        )
        guard !credential.isEmpty else {
            throw SocialLoginError.invalidCredential
        }

        let request = SocialLoginRequestDTO(credential: credential)
        let response = try await networkManager.request(
            AuthAPI.login(provider: provider, request: request),
            as: SocialLoginResponseDTO.self
        )

        guard response.isSuccess else {
            throw NetworkError.apiError(
                code: response.code ?? "",
                message: response.message ?? "로그인에 실패했어요. 다시 시도해 주세요."
            )
        }
        guard let data = response.data else { throw NetworkError.decodingFail }

        switch data.status {
        case .withdrawalPending:
            throw NetworkError.apiError(
                code: data.status.rawValue,
                message: "탈퇴 유예 중인 계정이에요."
            )
        case .withdrawalLocked:
            throw NetworkError.apiError(
                code: data.status.rawValue,
                message: "아직 재가입할 수 없는 계정이에요."
            )
        case .success:
            guard let accessToken = data.accessToken, !accessToken.isEmpty,
                let refreshToken = data.refreshToken, !refreshToken.isEmpty
            else {
                throw NetworkError.decodingFail
            }

            try Task.checkCancellation()
            try tokenStore.update(
                accessToken: accessToken,
                refreshToken: refreshToken
            )
        }
    }
}
