//
//  ContentView.swift
//  swift-ui-pratice
//
//  Created by Tuấn Nhiên on 22/1/26.
//

import SwiftUI

struct MainView: View {
    @State var router = AppRouter()

    var body: some View {
        NavigationStack(path: $router.path) {
            router.view(for: .userList)
                .navigationDestination(for: AppRoute.self) { route in
                    router.view(for: route)
                        .navigationBarHidden(true)
                }
        }
        .environment(router)
    }
}

#Preview {
    MainView()
}
