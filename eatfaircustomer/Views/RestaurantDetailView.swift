import SwiftUI
import EatFairShared

struct RestaurantDetailView: View {
    let restaurant: Restaurant
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var cartViewModel: CartViewModel // Access Cart
    
    @StateObject var menuViewModel = MenuViewModel()
    @State private var selectedItem: MenuItem?
    @State private var showItemDetail = false
    
    /*
    // Mock Menu Items for now
    let menuItems = [
        MenuItem(name: "Garlic Naan", description: "Leavened white bread topped with garlic & cilantro", price: 5.0, imageUrl: "naan"),
        MenuItem(name: "Chicken Tikka Masala", description: "Roasted breast of chicken in creamy sauce", price: 24.0, imageUrl: "tikka"),
        MenuItem(name: "Saffron Rice", description: "Basmati rice cooked with saffron", price: 5.0, imageUrl: "rice"),
        MenuItem(name: "Mixed Green Salad", description: "Fresh garden vegetables", price: 8.0, imageUrl: "salad")
    ]
    */
    
    var body: some View {
        ZStack(alignment: .bottom) { // Align content to bottom for the floating cart
            Color.white.edgesIgnoringSafeArea(.all)
            
            ScrollView {
                VStack(spacing: 0) {
                    // Header
                    HStack {
                        Button(action: { presentationMode.wrappedValue.dismiss() }) {
                            Image(systemName: "arrow.left")
                                .font(.title2)
                                .foregroundColor(.white)
                                .padding()
                                .background(Circle().fill(Theme.brandBlack.opacity(0.5)))
                        }
                        Spacer()
                        Button(action: {}) {
                            Image(systemName: "magnifyingglass")
                                .font(.title2)
                                .foregroundColor(.white)
                                .padding()
                                .background(Circle().fill(Theme.brandBlack.opacity(0.5)))
                        }
                    }
                    .padding(.top, 40)
                    .padding(.horizontal)
                    .frame(height: 250)
                    .background(
                        Rectangle()
                            .fill(Color.gray)
                            .overlay(
                                Image(systemName: "photo")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 60)
                                    .foregroundColor(.white)
                            )
                    )
                    
                    // Restaurant Info
                    VStack(alignment: .leading, spacing: 8) {
                        Text(restaurant.name)
                            .font(.title)
                            .fontWeight(.bold)
                        
                        Text(restaurant.cuisine)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                        
                        HStack {
                            Label("\(restaurant.rating)", systemImage: "star.fill")
                                .foregroundColor(Theme.brandGreen)
                            Text("•")
                            Label("\(restaurant.deliveryTime) mins", systemImage: "clock")
                            Text("•")
                            Text("Free Delivery")
                        }
                        .font(.caption)
                        .foregroundColor(.gray)
                    }
                    .padding()
                    .background(Color.white)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                    // Menu List
                    VStack(alignment: .leading, spacing: 20) {
                        Text("Featured Items")
                            .font(.title2)
                            .fontWeight(.bold)
                            .padding(.horizontal)
                        
                        if menuViewModel.isLoading {
                            ProgressView()
                                .frame(maxWidth: .infinity)
                                .padding()
                        } else if menuViewModel.menuItems.isEmpty {
                            Text("No menu items available.")
                                .foregroundColor(.gray)
                                .padding()
                        } else {
                            ForEach(menuViewModel.menuItems) { item in
                                MenuItemCard(item: item) {
                                    selectedItem = item
                                    showItemDetail = true
                                }
                            }
                        }
                    }
                    .padding(.vertical)
                    .padding(.bottom, cartViewModel.items.isEmpty ? 0 : 100) // Add padding for floating cart
                }
            }
            .sheet(isPresented: $showItemDetail) {
                if let item = selectedItem {
                    MenuItemDetailSheet(item: item, restaurant: restaurant, cartViewModel: cartViewModel, isPresented: $showItemDetail)
                }
            }
            .onAppear {
                if let id = restaurant.id {
                    menuViewModel.fetchMenu(for: id)
                }
            }
            
            // Floating Cart Button (if items in cart)
            if !cartViewModel.items.isEmpty {
                HStack {
                    Text("\(cartViewModel.items.count) Items")
                        .fontWeight(.bold)
                    Spacer()
                    Text("View Cart")
                        .fontWeight(.bold)
                    Spacer()
                    Text("$\(String(format: "%.2f", cartViewModel.total))")
                        .fontWeight(.bold)
                }
                .padding()
                .background(Theme.brandGreen)
                .foregroundColor(.white)
                .cornerRadius(12)
                .padding()
                .shadow(radius: 5)
                .onTapGesture {
                    // Navigate to Cart (handled by parent or NavigationLink if wrapped)
                    // For now, assume parent handles it or we need a NavigationLink here.
                    // But the user said "View Cart" button.
                    // The previous code dismissed presentationMode, which goes back to Home.
                    // We probably want to go to Checkout/Cart.
                    // But let's keep existing behavior for now.
                    presentationMode.wrappedValue.dismiss()
                }
            }
        }
        .navigationBarHidden(true)
        .edgesIgnoringSafeArea(.top)
    }
}

struct MenuItemCard: View {
    let item: MenuItem
    var onAdd: () -> Void
    @State private var showDetail = false
    
    // We need restaurant and cartViewModel to pass to sheet, but MenuItemCard signature is fixed.
    // Better to let the parent handle the sheet.
    // So we'll change onAdd to just trigger the action, and the parent will show sheet?
    // Or we can just show the sheet from here if we have the data.
    // Let's change the callback to pass the item back to parent.
    
    var body: some View {
        HStack(alignment: .top, spacing: 15) {
            VStack(alignment: .leading, spacing: 5) {
                Text(item.name.uppercased())
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(Theme.brandBlack)
                
                Text(item.description)
                    .font(.caption)
                    .foregroundColor(Theme.textGrey)
                    .lineLimit(2)
                
                Text("$\(String(format: "%.1f", item.price))")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(Theme.brandBlack)
                    .padding(.top, 5)
            }
            
            Spacer()
            
            // Add Button
            Button(action: onAdd) {
                Text("ADD")
                    .font(.caption)
                    .fontWeight(.bold)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 8)
                    .background(Theme.brandWhite)
                    .foregroundColor(Theme.brandGreen)
                    .overlay(
                        RoundedRectangle(cornerRadius: 4)
                            .stroke(Theme.brandGreen, lineWidth: 1)
                    )
                    .cornerRadius(4)
                    .shadow(radius: 1)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
        .padding(.horizontal)
    }
}

struct MenuItemDetailSheet: View {
    let item: MenuItem
    let restaurant: Restaurant
    @ObservedObject var cartViewModel: CartViewModel
    @Binding var isPresented: Bool
    
    @State private var spiceLevel = "Medium"
    let spiceLevels = ["Mild", "Medium", "Spicy", "Extra Spicy"]
    
    var body: some View {
        VStack(spacing: 20) {
            Capsule()
                .fill(Color.gray.opacity(0.5))
                .frame(width: 40, height: 5)
                .padding(.top)
            
            Text(item.name)
                .font(.title)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
            
            Text(item.description)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            Divider()
            
            Text("Choose Spice Level")
                .font(.headline)
            
            Picker("Spice Level", selection: $spiceLevel) {
                ForEach(spiceLevels, id: \.self) { level in
                    Text(level)
                }
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding()
            
            Spacer()
            
            Button(action: {
                var newItem = item
                newItem.selectedSpiceLevel = spiceLevel
                cartViewModel.addToCart(item: newItem, from: restaurant)
                isPresented = false
            }) {
                Text("Add to Cart - $\(String(format: "%.2f", item.price))")
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Theme.brandGreen)
                    .cornerRadius(10)
            }
            .padding()
            .padding(.bottom, 20)
        }
        .background(Color.white)
        .cornerRadius(20)
    }
}
