import SwiftUI

/// `CustomNavBar`: Thanh điều hướng tùy chỉnh, chuẩn 44pt (Apple HIG).
struct CustomNavBar: View {
    @Environment(AppRouter.self) var router
    let title: String
    var showBackButton: Bool = true // Mặc định hiển thị nút Back

    var body: some View {
        HStack {
            if showBackButton {
                backButton
            }
            
            Spacer()
            
            Text(title)
                .font(.headline)
                .foregroundColor(.black)
                .accessibilityAddTraits(.isHeader)
            
            Spacer()
            
            // Spacer cân bằng layout nếu có nút Back
            if showBackButton {
                Color.clear.frame(width: 44)
            }
        }
        .frame(height: 44)
        .padding(.horizontal)
        .background(
            Color.white.opacity(0.9)
                .ignoresSafeArea(edges: .top) // Mở rộng background lên status bar
        )
    }
    
    // MARK: - Subviews
    
    private var backButton: some View {
        Button(action: {
            router.pop()
        }) {
            Image(systemName: "chevron.left")
                .imageScale(.large)
                .frame(width: 44, height: 44) // Tăng vùng chạm
                .contentShape(Rectangle())
                .foregroundColor(.black)
        }
        .accessibilityLabel("Quay lại")
    }
}

// MARK: - Previews

struct CustomNavBar_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            CustomNavBar(title: "Tiêu đề Demo", showBackButton: true)
            Spacer()
        }
        .environment(AppRouter())
        .previewLayout(.sizeThatFits)
    }
}
