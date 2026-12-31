//
//  NetworkManager.swift
//  Bive
//
//  Created by yundal on 12/31/26.
//

import Alamofire
import Foundation

final class NetworkManager {
    private let session: Session
    private let authInterceptor: AuthInterceptor?

    init(session: Session = .default, authInterceptor: AuthInterceptor? = nil) {
        self.session = session
        self.authInterceptor = authInterceptor
    }

    func request<T: Decodable & Sendable, R: TargetType>(
        _ target: R,
        as dto: T.Type
    ) async throws(NetworkError) -> T {
        try await request(target, as: dto, allowsTokenRefresh: true)
    }
}

extension NetworkManager {

    fileprivate func request<T: Decodable & Sendable, R: TargetType>(
        _ target: R,
        as dto: T.Type,
        allowsTokenRefresh: Bool
    ) async throws(NetworkError) -> T {
        let urlRequest = try makeRequest(for: target)
        let response = await performRequest(dtoType: dto, request: urlRequest)

        do {
            return try parseResponse(response)
        } catch let error {
            guard case .httpStatusCode(401) = error,
                target.requiresAuthentication,
                allowsTokenRefresh
            else {
                throw error
            }

            guard
                let refreshedToken = try await authInterceptor?
                    .refreshAccessToken(), refreshedToken.isEmpty == false
            else {
                throw .refreshFailGoRoot
            }

            return try await request(target, as: dto, allowsTokenRefresh: false)
        }
    }

    fileprivate func makeRequest<R: TargetType>(for target: R)
        throws(NetworkError) -> URLRequest
    {
        do {
            let request = try target.asURLRequest()
            return authInterceptor?.adapt(request, for: target) ?? request
        } catch {
            throw .routerError(error)
        }
    }

    fileprivate func performRequest<T: Decodable & Sendable>(
        dtoType: T.Type,
        request: URLRequest
    ) async -> DataResponse<T, AFError> {
        await session.request(request)
            .validate(statusCode: 200..<300)
            .serializingDecodable(
                dtoType,
                decoder: CodableManager.shared.responseDecoder
            )
            .response
    }

    fileprivate func parseResponse<T: Decodable & Sendable>(
        _ response: DataResponse<T, AFError>
    ) throws(NetworkError) -> T {
        switch response.result {
        case .success(let data):
            return data
        case .failure(let error):
            if error.isExplicitlyCancelledError {
                throw .cancel
            }

            if error.isSessionTaskError,
                let underlyingError = error.underlyingError as NSError?,
                underlyingError.domain == NSURLErrorDomain
            {
                switch underlyingError.code {
                case NSURLErrorTimedOut:
                    throw .timeOut
                case NSURLErrorNotConnectedToInternet,
                    NSURLErrorNetworkConnectionLost,
                    NSURLErrorCannotFindHost,
                    NSURLErrorCannotConnectToHost:
                    throw .networkUnavailable
                default:
                    throw .unknown(errorCode: String(underlyingError.code))
                }
            }

            if let statusCode = response.response?.statusCode,
                !(200..<300).contains(statusCode)
            {
                throw .httpStatusCode(statusCode)
            }

            if error.isResponseSerializationError {
                throw .decodingFail
            }

            throw .unknown(errorCode: "requestFailed")
        }
    }
}
