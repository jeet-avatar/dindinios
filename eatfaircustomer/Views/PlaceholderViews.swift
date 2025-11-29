import SwiftUI



struct NotificationsView: View {
    @State private var orderUpdates = true
    @State private var promotions = false
    
    var body: some View {
        Form {
            Section(header: Text("Push Notifications")) {
                Toggle("Order Updates", isOn: $orderUpdates)
                Toggle("Promotions & Offers", isOn: $promotions)
            }
        }
        .navigationTitle("Notifications")
    }
}

struct HelpSupportView: View {
    var body: some View {
        List {
            Section(header: Text("FAQ")) {
                NavigationLink("How to place an order?", destination: Text("Select items -> Add to Cart -> Checkout"))
                NavigationLink("Where is my order?", destination: Text("Go to the 'Orders' tab to track status."))
                NavigationLink("Payment issues", destination: Text("Contact support at support@eatfair.com"))
            }
            
            Section(header: Text("Contact Us")) {
                HStack {
                    Image(systemName: "envelope.fill")
                    Text("support@eatfair.com")
                }
                HStack {
                    Image(systemName: "phone.fill")
                    Text("+1 (555) 123-4567")
                }
            }
        }
        .navigationTitle("Help & Support")
    }
}
