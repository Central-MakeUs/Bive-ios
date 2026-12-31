//
//  KakaoLoginService.swift
//  Bive
//
//  Created by yundal on 12/31/26.
//

import KakaoSDKAuth
import KakaoSDKCommon
import KakaoSDKUser

@MainActor
final class KakaoLoginService: SocialLoginService {
    let provider: SocialLoginProvider = .kakao

    private static var isLoggingIn = false

    func login() async throws(SocialLoginError) -> String {
        guard !Task.isCancelled else { throw .cancelled }
        guard !Self.isLoggingIn else { throw .alreadyInProgress }
        guard let appKey = try? KakaoSDK.shared.appKey(), !appKey.isEmpty else {
            throw .authenticationFailed
        }

        Self.isLoggingIn = true
        defer { Self.isLoggingIn = false }

        do {
            return try await authenticate()
        } catch let error as SocialLoginError {
            throw error
        } catch SdkError.ClientFailed(.Cancelled, _), SdkError.AuthFailed( .AccessDenied, _ )
        {
            throw .cancelled
        } catch {
            throw .authenticationFailed
        }
    }
}


// MARK: - Logics

extension KakaoLoginService {
    fileprivate func authenticate() async throws -> String {
        do {
            return try await requestLogin { completion in
                UserApi.shared.loginWithKakaoTalk(
                    launchMethod: .UniversalLinkOnly,
                    completion: completion
                )
            }
        } catch SdkError.ClientFailed(.NotSupported, _),
            SdkError.ClientFailed(.TokenNotFound, _),
            SdkError.AuthFailed(.LoginRequired, _),
            SdkError.AuthFailed(.ConsentRequired, _),
            SdkError.AuthFailed(.InteractionRequired, _)
        {
            return try await requestLogin { completion in
                UserApi.shared.loginWithKakaoAccount(completion: completion)
            }
        }
    }

    fileprivate func requestLogin(
        _ start: (@escaping (OAuthToken?, Error?) -> Void) -> Void) async throws -> String {
        guard !Task.isCancelled else { throw SocialLoginError.cancelled }

        let (tokens, continuation) = AsyncThrowingStream<String, Error>
            .makeStream()
        let timeout = Task {
            try await Task.sleep(for: .seconds(60))
            continuation.finish(throwing: SocialLoginError.timeout)
        }
        defer {
            timeout.cancel()
            continuation.finish()
        }

        start { token, error in
            if let error {
                continuation.finish(throwing: error)
            } else if let accessToken = token?.accessToken, !accessToken.isEmpty
            {
                continuation.yield(accessToken)
                continuation.finish()
            } else {
                continuation.finish(
                    throwing: SocialLoginError.invalidCredential
                )
            }
        }

        var iterator = tokens.makeAsyncIterator()
        guard let token = try await iterator.next(), !Task.isCancelled else {
            throw SocialLoginError.cancelled
        }
        return token
    }
}
