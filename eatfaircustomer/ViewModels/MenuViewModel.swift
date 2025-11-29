import SwiftUI
import Combine
import FirebaseFirestore
import EatFairShared

class MenuViewModel: ObservableObject {
    @Published var menuItems: [MenuItem] = []
    @Published var isLoading = false
    
    private var db = Firestore.firestore()
    
    func fetchMenu(for restaurantId: String) {
        isLoading = true
        
        // 1. Try fetching from Firestore (collection: menu_items)
        let collectionRef = db.collection("restaurants").document(restaurantId).collection("menu_items")
        print("Fetching menu from: \(collectionRef.path)")
        
        collectionRef.getDocuments { snapshot, error in
            Task { @MainActor in
                if let error = error {
                    print("Error fetching menu: \(error)")
                    self.loadFallbackMenu(for: restaurantId)
                    return
                }
                
                if let snapshot = snapshot, !snapshot.isEmpty {
                    print("Found \(snapshot.documents.count) items in DB")
                    self.menuItems = snapshot.documents.compactMap { doc in
                        try? doc.data(as: MenuItem.self)
                    }
                    self.isLoading = false
                } else {
                    print("No menu items found in DB at path: \(collectionRef.path). Loading fallback.")
                    self.loadFallbackMenu(for: restaurantId)
                }
            }
        }
    }
    
    private func loadFallbackMenu(for restaurantId: String) {
        // Fallback data matching Android's hardcoded data
        let allMenuItems: [MenuItem] = [
            // Natraj (ID 12)
            MenuItem(id: "87", name: "Garlic Naan", description: "Leavened white bread topped with garlic & cilantro baked to order in the tandoor", price: 5.0, imageUrl: "https://s3-media1.fl.yelpcdn.com/bphoto/A5Ky-6s0kl9i9c3v3p_OIA/o.jpg"),
            MenuItem(id: "88", name: "Chicken Tikka Masala", description: "Everybody's Favorite! Tandoori roasted breast of chicken in a velvety sauce of tomatoes, onions & cream", price: 24.0, imageUrl: "https://s3-media1.fl.yelpcdn.com/bphoto/A5Ky-6s0kl9i9c3v3p_OIA/o.jpg"),
            MenuItem(id: "89", name: "Saffron Rice", description: "Basmati rice cooked with saffron", price: 5.0, imageUrl: "https://s3-media1.fl.yelpcdn.com/bphoto/A5Ky-6s0kl9i9c3v3p_OIA/o.jpg"),
            MenuItem(id: "90", name: "Mixed Green Salad", description: "Fresh garden vegetables", price: 8.0, imageUrl: "https://s3-media1.fl.yelpcdn.com/bphoto/A5Ky-6s0kl9i9c3v3p_OIA/o.jpg"),
            MenuItem(id: "91", name: "Mango Corn Soup", description: "Sweet and savory soup", price: 6.0, imageUrl: "https://s3-media1.fl.yelpcdn.com/bphoto/A5Ky-6s0kl9i9c3v3p_OIA/o.jpg"),
            MenuItem(id: "92", name: "Butter Chicken", description: "Classic butter chicken in tomato gravy", price: 22.0, imageUrl: "https://s3-media1.fl.yelpcdn.com/bphoto/A5Ky-6s0kl9i9c3v3p_OIA/o.jpg"),
            MenuItem(id: "93", name: "Paneer Tikka", description: "Cottage cheese marinated in spices", price: 18.0, imageUrl: "https://s3-media1.fl.yelpcdn.com/bphoto/A5Ky-6s0kl9i9c3v3p_OIA/o.jpg"),
            MenuItem(id: "94", name: "Dal Makhani", description: "Black lentils cooked overnight", price: 16.0, imageUrl: "https://s3-media1.fl.yelpcdn.com/bphoto/A5Ky-6s0kl9i9c3v3p_OIA/o.jpg"),
            MenuItem(id: "95", name: "Tandoori Roti", description: "Whole wheat bread", price: 4.0, imageUrl: "https://s3-media1.fl.yelpcdn.com/bphoto/A5Ky-6s0kl9i9c3v3p_OIA/o.jpg"),
            MenuItem(id: "96", name: "Gulab Jamun", description: "Sweet milk dumplings", price: 6.0, imageUrl: "https://s3-media1.fl.yelpcdn.com/bphoto/A5Ky-6s0kl9i9c3v3p_OIA/o.jpg"),
            
            // Desi Laddu House (ID 2)
            MenuItem(id: "1", name: "Kaju Barfi", description: "Indulge in the heavenly sweetness of kaju barfi", price: 42.0, imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/Kaju_katli_sweet.jpg/1200px-Kaju_katli_sweet.jpg"),
            MenuItem(id: "2", name: "Motichoor Laddu", description: "Tiny chickpea flour pearls fried and soaked in syrup", price: 12.0, imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/Kaju_katli_sweet.jpg/1200px-Kaju_katli_sweet.jpg"),
            MenuItem(id: "3", name: "Besan Laddu", description: "Roasted chickpea flour balls with ghee", price: 15.0, imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/Kaju_katli_sweet.jpg/1200px-Kaju_katli_sweet.jpg"),
            MenuItem(id: "4", name: "Rasgulla", description: "Spongy cottage cheese balls in syrup", price: 20.0, imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/Kaju_katli_sweet.jpg/1200px-Kaju_katli_sweet.jpg"),
            MenuItem(id: "5", name: "Jalebi", description: "Crispy fried spirals soaked in syrup", price: 10.0, imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/Kaju_katli_sweet.jpg/1200px-Kaju_katli_sweet.jpg"),
            MenuItem(id: "6", name: "Samosa", description: "Fried pastry with savory filling", price: 5.0, imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/Kaju_katli_sweet.jpg/1200px-Kaju_katli_sweet.jpg"),
            MenuItem(id: "7", name: "Dhokla", description: "Steamed savory cake", price: 8.0, imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/Kaju_katli_sweet.jpg/1200px-Kaju_katli_sweet.jpg"),
            MenuItem(id: "8", name: "Kachori", description: "Spicy fried snack", price: 6.0, imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/Kaju_katli_sweet.jpg/1200px-Kaju_katli_sweet.jpg"),
            MenuItem(id: "9", name: "Lassi", description: "Yogurt based drink", price: 8.0, imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/Kaju_katli_sweet.jpg/1200px-Kaju_katli_sweet.jpg"),
            MenuItem(id: "10", name: "Masala Chai", description: "Spiced tea", price: 4.0, imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/Kaju_katli_sweet.jpg/1200px-Kaju_katli_sweet.jpg")
        ]
        
        // Filter based on restaurantId
        // Note: Since MenuItem doesn't have restaurantId in our iOS model yet, we map manually or add it.
        // For now, I'll just return specific lists based on ID.
        
        if restaurantId == "12" {
            // Natraj: IDs 87-96 (First 10 items)
            self.menuItems = allMenuItems.filter { ["87", "88", "89", "90", "91", "92", "93", "94", "95", "96"].contains($0.id ?? "") }
        } else if restaurantId == "2" {
            // Desi Laddu House: IDs 1-10 (Last 10 items)
            self.menuItems = allMenuItems.filter { ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10"].contains($0.id ?? "") }
        } else {
            // Default random items if unknown ID
            self.menuItems = Array(allMenuItems.prefix(5))
        }
        
        self.isLoading = false
    }
}
