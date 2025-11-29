import SwiftUI
import EatFairShared

struct HomeView: View {
    @StateObject var viewModel = HomeViewModel()
    @EnvironmentObject var addressViewModel: AddressViewModel
    @State private var showLocationPicker = false
    @State private var searchText = ""
    
    var body: some View {
        NavigationView {
            ZStack(alignment: .bottom) {
                Theme.brandGrey.edgesIgnoringSafeArea(.all)
                
                VStack(spacing: 0) {
                    // Header (Uber Eats Style)
                    VStack(spacing: 0) {
                        // Address Selector
                        Button(action: { showLocationPicker = true }) {
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("Deliver to")
                                        .font(.caption)
                                        .foregroundColor(Theme.textGrey)
                                    HStack {
                                        Text(addressViewModel.selectedAddress?.locationName ?? "Select Address")
                                            .font(.headline)
                                            .fontWeight(.bold)
                                            .foregroundColor(Theme.brandBlack)
                                        Image(systemName: "chevron.down")
                                            .font(.caption)
                                            .foregroundColor(Theme.brandBlack)
                                    }
                                    if let address = addressViewModel.selectedAddress {
                                        Text("\(address.street), \(address.city)")
                                            .font(.caption)
                                            .foregroundColor(Theme.textGrey)
                                            .lineLimit(1)
                                    }
                                }
                                Spacer()
                                
                                NavigationLink(destination: ProfileView()) {
                                    Image(systemName: "person.circle")
                                        .font(.title)
                                        .foregroundColor(Theme.brandBlack)
                                }
                            }
                            .padding()
                        }
                        .sheet(isPresented: $showLocationPicker) {
                            LocationPickerView(viewModel: addressViewModel, isPresented: $showLocationPicker)
                        }
                        
                        // Search Bar
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.gray)
                            TextField("Search restaurants...", text: $searchText)
                        }
                        .padding(10)
                        .background(Color.white)
                        .cornerRadius(8)
                        .padding([.horizontal, .bottom])
                    }
                    .background(Color.white)
                    .shadow(color: Color.black.opacity(0.05), radius: 2, x: 0, y: 2)
                    
                    // Restaurant List
                    ScrollView {
                        LazyVStack(spacing: 20) {
                            if viewModel.isLoading {
                                ProgressView()
                                    .padding(.top, 50)
                            } else if viewModel.restaurants.isEmpty {
                                // Empty State
                                VStack(spacing: 20) {
                                    Text("No restaurants found.")
                                        .foregroundColor(Theme.textGrey)
                                }
                                .padding(.top, 50)
                            } else {
                                ForEach(viewModel.restaurants) { restaurant in
                                    NavigationLink(destination: RestaurantDetailView(restaurant: restaurant)) {
                                        AndroidStyleRestaurantCard(restaurant: restaurant)
                                    }
                                }
                            }
                        }
                        .padding()
                        .padding(.bottom, 80) // Space for floating bar
                    }
                }
                
                // Floating "Track Order" Bar
                NavigationLink(destination: TrackOrderMapView()) {
                    HStack {
                        Image(systemName: "bicycle")
                            .font(.title2)
                            .foregroundColor(Theme.brandBlack)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Your order is on its way!")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(Theme.brandBlack)
                            Text("Est. arrival: 20-25 mins")
                                .font(.caption)
                                .foregroundColor(Theme.textGrey)
                        }
                        
                        Spacer()
                        
                        Text("TRACK ORDER")
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundColor(Theme.brandBlack)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)
                    .padding()
                }
            }
            .navigationBarHidden(true)
            .onAppear {
                viewModel.fetchRestaurants()
            }
        }
    }
}

struct AndroidStyleRestaurantCard: View {
    let restaurant: Restaurant
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Image Section
            ZStack(alignment: .bottomLeading) {
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(height: 180)
                    .overlay(
                        Image(systemName: "photo")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 50)
                            .foregroundColor(.gray)
                    )
                
                // Time/Distance Overlay
                HStack(spacing: 12) {
                    Label("\(restaurant.deliveryTime) mins", systemImage: "clock.fill")
                    // Label("1.5 mi", systemImage: "location.fill") // TODO: Calculate actual distance
                }
                .font(.caption)
                .padding(6)
                .background(Color.black.opacity(0.6))
                .foregroundColor(.white)
                .cornerRadius(4)
                .padding(12)
            }
            
            // Details Section
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(restaurant.name)
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(Theme.brandBlack)
                    
                    Text(restaurant.cuisine)
                        .font(.subheadline)
                        .foregroundColor(Theme.textGrey)
                }
                
                Spacer()
                
                // Rating Badge (Green)
                HStack(spacing: 2) {
                    Image(systemName: "star.fill")
                    .font(.caption2)
                    Text(String(format: "%.1f", restaurant.rating))
                        .font(.subheadline)
                        .fontWeight(.bold)
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Theme.brandGreen)
                .foregroundColor(.white)
                .cornerRadius(4)
            }
            .padding()
        }
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 2)
    }
}
