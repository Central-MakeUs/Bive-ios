//
//  ServerAPI.swift
//  Bive
//
//  Created by yundal on 12/31/26.
//

import Foundation

enum ServerAPI {
    static let baseURL = Bundle.main.object(forInfoDictionaryKey: "BASE_URL") as? String ?? ""
}
