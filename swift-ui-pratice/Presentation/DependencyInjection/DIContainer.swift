//
//  AppAssembler.swift
//  swift-ui-pratice
//
//  Created by Cline on 23/01/2026.
//

import Foundation

class DIContainer {
    static let shared = DIContainer()
    
    private init() {}
    
    // Repositories
    func userRepository() -> UserRepositoryProtocol {
        return UserRepository()
    }
    
    // ViewModels
    func userListViewModel() -> UserListViewModel {
        return UserListViewModel(userRepository: userRepository())
    }
    
    func productDetailViewModel(productId: String) -> ProductDetailViewModel {
        return ProductDetailViewModel(productId: productId, userRepository: userRepository())
    }
}
