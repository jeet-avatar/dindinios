import SwiftUI

struct OrderSuccessView: View {
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var cartViewModel: CartViewModel
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(Theme.brandGreen)
            
            Text("Order Placed Successfully!")
                .font(.title)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
            
            Text("Your food is being prepared.")
                .foregroundColor(Theme.textGrey)
            
            Spacer().frame(height: 30)
            
            NavigationLink(destination: TrackOrderMapView()) {
                Text("Track Order")
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Theme.brandOrange)
                    .cornerRadius(12)
            }
            .padding(.horizontal)
            .simultaneousGesture(TapGesture().onEnded {
                cartViewModel.clearCart()
            })
            
            Button(action: {
                cartViewModel.clearCart()
                // Dismiss to go back to main tab (Home or Cart)
                // Since Cart is empty, user might want to go Home.
                // For now, just dismissing this view might not be enough if it's in a stack.
                // We'll rely on the user navigating via tabs.
            }) {
                Text("Continue Shopping")
                    .fontWeight(.bold)
                    .foregroundColor(Theme.brandOrange)
                    .padding()
            }
        }
        .padding()
        .navigationBarHidden(true)
    }
}
