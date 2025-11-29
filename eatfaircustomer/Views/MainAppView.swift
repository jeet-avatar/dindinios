import SwiftUI

struct MainAppView: View {
    @StateObject private var authViewModel = AuthViewModel()
    @StateObject private var cartViewModel = CartViewModel() // Shared Cart State
    
    var body: some View {
        Group {
            if authViewModel.isAuthenticated {
                // Main App Flow
                TabView {
                    HomeView()
                        .tabItem {
                            Label("Home", systemImage: "house")
                        }
                    
                    CartView()
                        .tabItem {
                            Label("Cart", systemImage: "cart")
                        }
                        .badge(cartViewModel.items.count)
                    
                    OrderHistoryView()
                        .tabItem {
                            Label("Orders", systemImage: "clock")
                        }
                    
                    ProfileView()
                        .tabItem {
                            Label("Profile", systemImage: "person")
                        }
                }
                .accentColor(Theme.brandOrange) // Set Tab Bar Color
                .environmentObject(cartViewModel) // Inject CartViewModel
            } else {
                // Auth Flow
                LoginView(authViewModel: authViewModel)
            }
        }
    }
}
