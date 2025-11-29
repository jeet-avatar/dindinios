import SwiftUI
import EatFairShared

struct OrderHistoryView: View {
    @StateObject var viewModel = OrderHistoryViewModel()
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.brandGrey.edgesIgnoringSafeArea(.all)
                
                if viewModel.isLoading {
                    ProgressView()
                } else if viewModel.orders.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "clock")
                            .font(.system(size: 60))
                            .foregroundColor(Theme.textGrey)
                        Text("No past orders")
                            .font(.title2)
                            .foregroundColor(Theme.brandBlack)
                    }
                } else {
                    ScrollView {
                        LazyVStack(spacing: 15) {
                            ForEach(viewModel.orders) { order in
                                OrderCard(order: order)
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Your Orders")
            .onAppear {
                viewModel.fetchOrders()
            }
        }
    }
}

struct OrderCard: View {
    let order: Order
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(order.restaurant.name)
                    .font(.headline)
                    .fontWeight(.bold)
                Spacer()
                Text(order.status)
                    .font(.caption)
                    .fontWeight(.bold)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(statusColor(status: order.status).opacity(0.1))
                    .foregroundColor(statusColor(status: order.status))
                    .cornerRadius(4)
            }
            
            Divider()
            
            ForEach(order.items) { item in
                HStack {
                    Text(item.name)
                        .font(.subheadline)
                        .foregroundColor(Theme.textGrey)
                    Spacer()
                    Text("$\(String(format: "%.2f", item.price))")
                        .font(.subheadline)
                }
            }
            
            Divider()
            
            HStack {
                Text(Date(timeIntervalSince1970: TimeInterval(order.placedAt) / 1000), style: .date)
                    .font(.caption)
                    .foregroundColor(.gray)
                Spacer()
                Text("Total: $\(String(format: "%.2f", order.total))")
                    .fontWeight(.bold)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
    
    func statusColor(status: String) -> Color {
        switch status {
        case "Placed": return Theme.brandGreen
        case "Delivered": return .blue
        case "Cancelled": return .red
        default: return .gray
        }
    }
}
