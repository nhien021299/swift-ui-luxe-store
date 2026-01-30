import SwiftUI

struct ProductDetailView: View {
    @State var viewModel: ProductDetailViewModel

    init(productId: String, viewModel: ProductDetailViewModel? = nil) {
        self._viewModel = State(initialValue: viewModel ?? DIContainer.shared.productDetailViewModel(productId: productId))
    }

    var body: some View {
        VStack(spacing: 0) {
            CustomNavBar(title: "Product Detail", showBackButton: true)
            
            if viewModel.isLoading {
                ProgressView()
                    .padding()
            } else if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .padding()
            } else if let user = viewModel.user {
                VStack(alignment: .leading, spacing: 10) {
                    Text("User ID: \(user.id)")
                    Text("User Name: \(user.name)")
                    Text("User Email: \(user.email)")
                }
                .padding()
            }
            
            Spacer()
        }
    }
}
