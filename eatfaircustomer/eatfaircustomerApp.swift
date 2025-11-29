import SwiftUI
import FirebaseCore

class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()
    // Uncomment the line below to seed the database with menu items (Run once then comment out)
    DatabaseSeeder.shared.seedMenuData()
    DatabaseSeeder.shared.seedTestOrder()
    return true
  }
}

@main
struct eatfaircustomerApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    
    @StateObject var addressViewModel = AddressViewModel()
    @StateObject var cartViewModel = CartViewModel()
    
    var body: some Scene {
        WindowGroup {
            MainAppView()
                .environmentObject(addressViewModel)
                .environmentObject(cartViewModel)
        }
    }
}
