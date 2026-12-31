//
//  RouterError.swift
//  Bive
//
//  Created by yundal on 12/31/26.
//

import Foundation

public enum RouterError: Error, Equatable {
    case urlFail(url: String)
    case invalidRequest
    case encodingFail
}

extension RouterError: LocalizedError {
    public var errorDescription: String? {
        switch self {
        case .urlFail(let url):
            return "유효하지 않은 URL입니다: \(url)"
            
        case .invalidRequest:
            return "요청을 생성하지 못했습니다."
            
        case .encodingFail:
            return "요청 인코딩에 실패했습니다."
        }
    }
}
