//
//  ContentView.swift
//  TechXplore
//

import SwiftUI

struct ContentView: View {
    @State private var authService = AuthService()

    var body: some View {
        if authService.isAuthenticated {
            NavigationStack {
                CardView(authService: authService)
            }
            .preferredColorScheme(.dark)
        } else {
            LoginView(authService: authService)
        }
    }
}

#Preview {
    ContentView()
}
