//
//  AuthInterceptor.swift
//  Bive
//
//  Created by yundal on 12/31/26.
//

import Foundation

protocol AccessTokenRefreshing: AnyObject {
    func refreshAccessToken() async throws(NetworkError) -> TokenRefreshResult?
}

final class AuthInterceptor {
    private let tokenStore: TokenStoring
    private let tokenRefresher: AccessTokenRefreshing?

    init(
        tokenStore: TokenStoring,
        tokenRefresher: AccessTokenRefreshing? = nil
    ) {
        self.tokenStore = tokenStore
        self.tokenRefresher = tokenRefresher
    }

    func adapt(_ request: URLRequest, for target: any TargetType) -> URLRequest
    {
        guard target.requiresAuthentication,
            let accessToken = tokenStore.accessToken,
            accessToken.isEmpty == false,
            request.value(forHTTPHeaderField: "Authorization") == nil
        else {
            return request
        }

        var request = request
        request.setValue(
            "Bearer \(accessToken)",
            forHTTPHeaderField: "Authorization"
        )
        return request
    }

    func refreshAccessToken() async throws(NetworkError) -> String? {
        guard let result = try await tokenRefresher?.refreshAccessToken(),
            !result.accessToken.isEmpty
        else {
            return nil
        }

        let refreshToken =
            result.refreshToken?.isEmpty == false
            ? result.refreshToken : tokenStore.refreshToken
        do {
            try tokenStore.update(
                accessToken: result.accessToken,
                refreshToken: refreshToken
            )
        } catch {
            throw .refreshFailGoRoot
        }
        return result.accessToken
    }
}
