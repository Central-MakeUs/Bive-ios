//
//  SocialLoginResponseDTO.swift
//  Bive
//
//  Created by yundal on 12/31/26.
//

struct SocialLoginResponseDTO: Decodable, Sendable {
    struct LoginData: Decodable {
        enum Status: String, Decodable {
            case success = "SUCCESS"
            case withdrawalPending = "WITHDRAWAL_PENDING"
            case withdrawalLocked = "WITHDRAWAL_LOCKED"
        }

        let status: Status
        let accessToken: String?
        let refreshToken: String?
    }

    let isSuccess: Bool
    let code: String?
    let message: String?
    let data: LoginData?
}
