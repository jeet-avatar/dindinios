import SwiftUI
import Combine
import FirebaseFirestore
import EatFairShared
import CoreLocation

class HomeViewModel: ObservableObject {
    @Published var restaurants: [Restaurant] = []
    @Published var isLoading: Bool = false
    private var db = Firestore.firestore()
    
    func fetchRestaurants() {
        isLoading = true
        // Fetch all restaurants from Firestore
        // In a production app, you would use GeoFire or server-side filtering
        db.collection("restaurants").addSnapshotListener { (querySnapshot, error) in
            guard let documents = querySnapshot?.documents else {
                print("No documents")
                self.isLoading = false
                return
            }
            
            self.restaurants = documents.compactMap { queryDocumentSnapshot -> Restaurant? in
                return try? queryDocumentSnapshot.data(as: Restaurant.self)
            }
            self.isLoading = false
        }
    }
}
