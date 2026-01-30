//
//  User.swift
//  swift-ui-pratice
//
//  Created by Cline on 23/01/2026.
//

import Foundation

struct User: Identifiable, Codable {
    let id: String
    let name: String
    let email: String
}