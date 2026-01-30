//
//  UserRepositoryProtocol.swift
//  swift-ui-pratice
//
//  Created by Cline on 23/01/2026.
//

import Foundation

protocol UserRepositoryProtocol {
    func getUsers() async throws -> [User]
    func getUser(id: String) async throws -> User
}