import Observation
import SwiftUI

enum AppRoute: Hashable, Identifiable {
    case userList
    case productDetail(id: String)
    
    var id: String {
        switch self {
        case .userList:
            return "userList"
        case .productDetail(let id):
            return "productDetail_\(id)"
        }
    }
}

@Observable
class AppRouter {
    var path = NavigationPath()
    
    func navigate(to route: AppRoute) {
        path.append(route)
    }
    
    func pop() {
        path.removeLast()
    }
    
    func popToRoot() {
        path.removeLast(path.count)
    }
    
    @ViewBuilder
    func view(for route: AppRoute) -> some View {
        switch route {
        case .userList:
            UserListView()
        case .productDetail(let id):
            ProductDetailView(productId: id)
        }
    }
}
