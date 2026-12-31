//
//  TargetType.swift
//  Bive
//
//  Created by yundal on 12/31/26.
//

import Alamofire
import Foundation

public enum EncodingType {
    case url
    case json
}

public protocol TargetType {

    var method: HTTPMethod { get }

    var baseURL: String { get }

    var path: String { get }

    var optionalHeaders: HTTPHeaders? { get }  // secretHeader 말고도 추가적인 헤더가 필요시

    var headers: HTTPHeaders { get }  // 다 합쳐진 헤더

    var parameters: Parameters? { get }

    var body: Data? { get throws(RouterError) }

    var encodingType: EncodingType { get }

    var requiresAuthentication: Bool { get }
}

extension TargetType {

    public var requiresAuthentication: Bool {
        false
    }

    public var baseURL: String {
        ServerAPI.baseURL
    }

    public var headers: HTTPHeaders {
        var combine: HTTPHeaders = [
            "Accept": "application/json;charset=UTF-8",
            "Content-Type": "application/json;charset=UTF-8",
        ]
        if let optionalHeaders {
            optionalHeaders.forEach { header in
                combine.add(header)
            }
        }
        return combine
    }

    public func asURLRequest() throws(RouterError) -> URLRequest {
        guard let url = URL(string: baseURL),
            let scheme = url.scheme?.lowercased(),
            scheme == "https" || scheme == "http",
            let host = url.host, !host.isEmpty
        else {
            throw .urlFail(url: baseURL)
        }

        var request: URLRequest
        do {
            request = try URLRequest(
                url: url.appending(path: path),
                method: method,
                headers: headers
            )
        } catch {
            throw .invalidRequest
        }

        do {
            switch encodingType {
            case .url:
                return try URLEncoding.queryString.encode(
                    request,
                    with: parameters
                )
            case .json:
                guard let body = try body else {
                    return try JSONEncoding.default.encode(
                        request,
                        withJSONObject: parameters
                    )
                }
                request.httpBody = body
                if request.value(forHTTPHeaderField: "Content-Type") == nil {
                    request.setValue(
                        "application/json",
                        forHTTPHeaderField: "Content-Type"
                    )
                }
                return request
            }
        } catch {
            throw .encodingFail
        }
    }

    public func requestToBody(_ request: Encodable) throws(RouterError) -> Data
    {
        do {
            return try CodableManager.shared.jsonEncoding(from: request)
        } catch {
            throw .encodingFail
        }
    }
}
