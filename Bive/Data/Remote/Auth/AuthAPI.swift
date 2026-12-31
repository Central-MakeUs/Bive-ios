//
//  AuthAPI.swift
//  Bive
//
//  Created by yundal on 12/31/26.
//

import Alamofire
import Foundation

enum AuthAPI: TargetType {
    case login(provider: SocialLoginProvider, request: SocialLoginRequestDTO)

    var method: HTTPMethod { .post }

    var path: String {
        switch self {
        case .login(let provider, _):
            return "/api/v1/auth/oauth/\(provider.rawValue)"
        }
    }

    var optionalHeaders: HTTPHeaders? { nil }
    var parameters: Parameters? { nil }
    var encodingType: EncodingType { .json }

    var body: Data? {
        get throws(RouterError) {
            switch self {
            case .login(_, let request):
                return try requestToBody(request)
            }
        }
    }
}
