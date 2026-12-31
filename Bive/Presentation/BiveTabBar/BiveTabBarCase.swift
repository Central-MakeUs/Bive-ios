//
//  BiveTabBarCase.swift
//  Bive
//
//  Created by mac on 12/31/26.
//

import Foundation


enum BiveTabBarCase: CaseIterable {
    case home
    case likes
    case profile
}

// MARK: TITLE RAW VALUE
extension BiveTabBarCase {
    
    var title: String {
        switch self {
        case .home:
            return "홈"
            
        case .likes:
            return "좋아요"
            
        case .profile:
            return "프로필"
        }
    }
}
