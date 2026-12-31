//
//  KeychainTokenStore.swift
//  Bive
//
//  Created by yundal on 12/31/26.
//

import Foundation
import Security

final class KeychainTokenStore: TokenStoring {
    private struct Session: Codable {
        let accessToken: String
        let refreshToken: String?
    }

    private let service: String

    init(service: String) {
        self.service = service
    }

    private var query: [String: Any] {
        [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: "authSession",
        ]
    }

    private var session: Session? {
        var attributes = query
        attributes[kSecReturnData as String] = true
        var result: CFTypeRef?
        guard
            SecItemCopyMatching(attributes as CFDictionary, &result)
                == errSecSuccess,
            let data = result as? Data
        else { return nil }
        return try? JSONDecoder().decode(Session.self, from: data)
    }

    var accessToken: String? { session?.accessToken }
    var refreshToken: String? { session?.refreshToken }

    func update(accessToken: String, refreshToken: String?) throws {
        // 두 토큰을 한 항목으로 저장해 같은 세션의 값으로 함께 교체한다.
        let session = Session(
            accessToken: accessToken,
            refreshToken: refreshToken
        )
        let data = try JSONEncoder().encode(session)
        let values = [kSecValueData as String: data]
        var status = SecItemUpdate(
            query as CFDictionary,
            values as CFDictionary
        )
        if status == errSecItemNotFound {
            var attributes = query
            attributes[kSecAttrAccessible as String] =
                kSecAttrAccessibleWhenUnlockedThisDeviceOnly
            attributes[kSecValueData as String] = data
            status = SecItemAdd(attributes as CFDictionary, nil)
        }
        guard status == errSecSuccess else { throw StorageError.writeFailed }
    }

    func clear() throws {
        let status = SecItemDelete(query as CFDictionary)
        guard status == errSecSuccess || status == errSecItemNotFound else {
            throw StorageError.deleteFailed
        }
    }

    private enum StorageError: LocalizedError {
        case writeFailed
        case deleteFailed

        var errorDescription: String? {
            switch self {
            case .writeFailed:
                return "로그인 정보를 저장하지 못했어요. 다시 시도해 주세요."
                
            case .deleteFailed:
                return "로그인 정보를 삭제하지 못했어요."
            }
        }
    }
}
