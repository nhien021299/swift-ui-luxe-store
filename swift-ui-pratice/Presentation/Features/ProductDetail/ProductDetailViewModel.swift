import Observation

@Observable
class ProductDetailViewModel {
    var productId: String
    var user: User?
    var isLoading: Bool = false
    var errorMessage: String?

    private let userRepository: UserRepositoryProtocol

    init(productId: String, userRepository: UserRepositoryProtocol) {
        self.productId = productId
        self.userRepository = userRepository
        
        // Gọi fetch ngay khi khởi tạo
        Task {
            await fetchProductDetails()
        }
    }

    @MainActor
    func fetchProductDetails() async {
        isLoading = true
        errorMessage = nil
        do {
            self.user = try await userRepository.getUser(id: productId)
            isLoading = false
        } catch {
            self.errorMessage = error.localizedDescription
            isLoading = false
        }
    }
}
