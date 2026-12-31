//
//  TokenStoring.swift
//  Bive
//
//  Created by yundal on 12/31/26.
//

import Foundation

struct TokenRefreshResult: Sendable {
    let accessToken: String
    let refreshToken: String?
}

protocol TokenStoring: AnyObject {
    var accessToken: String? { get }
    var refreshToken: String? { get }

    func update(accessToken: String, refreshToken: String?) throws
    func clear() throws
}

final class InMemoryTokenStore: TokenStoring {
    var accessToken: String?
    var refreshToken: String?

    init(accessToken: String? = nil, refreshToken: String? = nil) {
        self.accessToken = accessToken
        self.refreshToken = refreshToken
    }

    func update(accessToken: String, refreshToken: String?) {
        self.accessToken = accessToken
        self.refreshToken = refreshToken
    }

    func clear() {
        accessToken = nil
        refreshToken = nil
    }
}
