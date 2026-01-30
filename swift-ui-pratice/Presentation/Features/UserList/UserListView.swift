import SwiftUI

struct UserListView: View {
    @Environment(AppRouter.self) var router
    @State var viewModel: UserListViewModel
    
    init(viewModel: UserListViewModel? = nil) {
        self._viewModel = State(initialValue: viewModel ?? DIContainer.shared.userListViewModel())
    }
    
    var body: some View {
        VStack(spacing: 0) {
            CustomNavBar(title: "Users List", showBackButton: false)
            
            contentView
        }
    }
    
    // MARK: - Subviews
    
    @ViewBuilder
    private var contentView: some View {
        ZStack {
            userList
            
            if viewModel.isLoading {
                ProgressView().scaleEffect(1.5)
            }
            
            if let errorMessage = viewModel.errorMessage {
                errorView(message: errorMessage)
            }
        }
    }
    
    private var userList: some View {
        List(viewModel.users) { user in
            Button {
                router.navigate(to: .productDetail(id: user.id))
            } label: {
                Text(user.name)
                    .font(.body)
                    .foregroundColor(.primary)
            }
        }
        .listStyle(.plain)
    }
    
    private func errorView(message: String) -> some View {
        Text(message)
            .foregroundColor(.red)
            .font(.footnote)
            .padding()
            .background(Color.red.opacity(0.1))
            .cornerRadius(8)
    }
}

// MARK: - Previews

struct UserListView_Previews: PreviewProvider {
    static var previews: some View {
        UserListView()
            .environment(AppRouter())
    }
}
