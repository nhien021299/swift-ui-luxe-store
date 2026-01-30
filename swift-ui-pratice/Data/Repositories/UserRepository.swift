//
//  UserRepository.swift
//  swift-ui-pratice
//
//  Created by Cline on 23/01/2026.
//

import Foundation

class UserRepository: UserRepositoryProtocol {
    private static var mockUsers: [User] = [
        User(id: "1", name: "John Doe", email: "john.doe@example.com"),
        User(id: "2", name: "Jane Smith", email: "jane.smith@example.com")
    ]

    func getUsers() async throws -> [User] {
        // Simulate network call or local data fetch
        return UserRepository.mockUsers
    }
    
    func getUser(id: String) async throws -> User {
        // Simulate fetching a single user
        if let user = UserRepository.mockUsers.first(where: { $0.id == id }) {
            return user
        }
        throw NSError(domain: "UserRepository", code: 404, userInfo: [NSLocalizedDescriptionKey: "User not found"])
    }
}
