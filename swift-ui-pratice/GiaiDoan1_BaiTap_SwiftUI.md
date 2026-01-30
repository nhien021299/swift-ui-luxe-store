# Giai đoạn 1: Nắm vững Presentation Layer (UI & Quản lý State - Junior Level)

Mục tiêu của giai đoạn này là bạn có thể xây dựng giao diện người dùng cơ bản và quản lý trạng thái trong một màn hình SwiftUI.

## 1. SwiftUI Basics (Thực hành trên `UserListView.swift` và các View mới):

*   **Views & Modifiers:** Hiểu cách các View cơ bản (Text, Image, Button, VStack, HStack, ZStack) hoạt động và cách sử dụng các modifier để tùy chỉnh chúng.
*   **Layouts:** Sử dụng `VStack`, `HStack`, `ZStack`, `GeometryReader` để tạo bố cục phức tạp.
*   **NavigationView & List:** Tìm hiểu sâu hơn về `NavigationView` và cách `List` hiển thị dữ liệu (như trong `UserListView`).
*   **Conditional Views:** Sử dụng `if`, `else`, `Group` để hiển thị View có điều kiện.
*   **Data Flow & State Management (State, Binding, ObservedObject, StateObject, EnvironmentObject):**
    *   **`@State`**: Quản lý trạng thái cục bộ trong một View. Ví dụ: một `Toggle` bật tắt.
    *   **`@Binding`**: Truyền trạng thái giữa các View cha-con một cách hai chiều.
    *   **`@ObservedObject` và `@StateObject`**: Đây là cốt lõi để kết nối View với `ViewModel` của bạn. Trong `UserListView`, bạn đang sử dụng `@StateObject` cho `UserListViewModel`. Hãy hiểu rõ sự khác biệt và khi nào nên dùng từng loại.
    *   **`@EnvironmentObject`**: Truyền dữ liệu xuyên suốt cây View mà không cần truyền tay qua từng View.
*   **Gestures:** Xử lý các tương tác của người dùng như `TapGesture`, `DragGesture`.

### Bài tập thực hành:

1.  **Thêm chức năng tìm kiếm người dùng vào `UserListView`**
    *   Thêm một `TextField` vào `UserListView` để người dùng nhập liệu tìm kiếm.
    *   Trong `UserListViewModel`, thêm một `@Published var searchText: String` để liên kết với `TextField`.
    *   Cũng trong `UserListViewModel`, thêm một `@Published var filteredUsers: [User]` để chứa danh sách người dùng đã lọc.
    *   Tạo một `private var allUsers: [User]` trong `UserListViewModel` để lưu trữ toàn bộ người dùng sau khi fetch từ repository.
    *   Implement hàm `private func filterUsers()` trong `UserListViewModel` để thực hiện logic lọc dựa trên `searchText` (ví dụ: so sánh tên người dùng).
    *   Cập nhật `fetchUsers()` trong `UserListViewModel` để lưu trữ dữ liệu vào `allUsers` và gọi `filterUsers()` sau khi fetch.
    *   Trong `UserListView`, thay đổi `List(viewModel.users)` thành `List(viewModel.filteredUsers)` để hiển thị kết quả tìm kiếm.

2.  **Tạo một `UserDetailView` mới, hiển thị chi tiết của một `User`**
    *   Tạo một file SwiftUI View mới có tên `UserDetailView.swift` trong thư mục `swift-ui-pratice/Presentation/Features/UserList/`.
    *   `UserDetailView` sẽ nhận một đối tượng `User` để hiển thị các thông tin chi tiết (id, name, email).
    *   Trong `UserListView`, làm cho mỗi hàng (`Text(user.name)`) có thể click được (ví dụ: sử dụng `NavigationLink` hoặc `Button` và `.sheet`) để chuyển sang `UserDetailView` với thông tin `User` tương ứng.
    *   Thử nghiệm truyền dữ liệu bằng `@Binding` hoặc truyền trực tiếp đối tượng `User` qua `NavigationLink`.

## 2. Form & User Input (Tạo View mới):

*   **`Form`, `TextField`, `SecureField`, `Toggle`, `Picker`, `Slider`, `Stepper`:** Xây dựng các form nhập liệu cơ bản.
*   **Validation:** Thêm logic kiểm tra dữ liệu đầu vào (ví dụ: kiểm tra email hợp lệ, mật khẩu đủ mạnh).

### Bài tập thực hành:

1.  **Tạo màn hình `LoginView`**
    *   Tạo một file SwiftUI View mới có tên `LoginView.swift` trong thư mục `swift-ui-pratice/Presentation/Features/Auth/`.
    *   Tạo một `LoginViewModel.swift` tương ứng trong cùng thư mục.
    *   `LoginView` sẽ có:
        *   Một `TextField` cho email/username.
        *   Một `SecureField` cho mật khẩu.
        *   Một `Button` để thực hiện đăng nhập.
    *   Sử dụng `@State` trong `LoginView` để quản lý input của `TextField` và `SecureField`.
    *   Trong `LoginViewModel`, thêm các `@Published` properties cho email/username và password.
    *   Implement hàm `login()` trong `LoginViewModel` (có thể là một hàm giả lập đơn giản trả về thành công/thất bại sau một khoảng thời gian delay).
    *   Kết nối `LoginView` với `LoginViewModel` bằng `@StateObject`.
    *   Thêm logic validation cơ bản cho email và mật khẩu (ví dụ: email không được trống và phải có định dạng email, mật khẩu không được trống và có ít nhất 6 ký tự).
    *   Hiển thị thông báo lỗi hoặc trạng thái loading trên `LoginView` dựa trên `LoginViewModel`.
