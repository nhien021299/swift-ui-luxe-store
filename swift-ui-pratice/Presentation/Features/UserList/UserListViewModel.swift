//
//  UserListViewModel.swift
//  swift-ui-pratice
//
//  Created by Cline on 23/01/2026.
//

import Observation

@Observable
class UserListViewModel {
    var users: [User] = []
    var isLoading: Bool = false
    var errorMessage: String? = nil

    private let userRepository: UserRepositoryProtocol

    init(userRepository: UserRepositoryProtocol) {
        self.userRepository = userRepository
        
        Task {
            await fetchUsers()
        }
    }

    @MainActor
    func fetchUsers() async {
        isLoading = true
        errorMessage = nil
        do {
            users = try await userRepository.getUsers()
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
