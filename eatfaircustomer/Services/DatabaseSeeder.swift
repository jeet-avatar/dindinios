import Foundation
import FirebaseFirestore
import EatFairShared

class DatabaseSeeder {
    static let shared = DatabaseSeeder()
    private let db = Firestore.firestore()
    
    func seedMenuData() {
        print("Seeding database...")
        
        // 1. Natraj Restaurant (ID: 12)
        let natraj = Restaurant(id: "12", name: "Natraj Restaurant", cuisine: "Indian", rating: 4.5, deliveryTime: "25 min", imageUrl: "https://s3-media1.fl.yelpcdn.com/bphoto/A5Ky-6s0kl9i9c3v3p_OIA/o.jpg", address: "12 Teaberry Lane, Rancho Santa Margarita, CA 92688", latitude: 33.6409, longitude: -117.6031, phone: "555-000-0001")
        
        saveRestaurant(natraj)
        
        let natrajItems = [
            MenuItem(name: "Garlic Naan", description: "Leavened white bread topped with garlic & cilantro", price: 5.0, imageUrl: "https://s3-media1.fl.yelpcdn.com/bphoto/A5Ky-6s0kl9i9c3v3p_OIA/o.jpg"),
            MenuItem(name: "Chicken Tikka Masala", description: "Roasted breast of chicken in creamy sauce", price: 24.0, imageUrl: "https://s3-media1.fl.yelpcdn.com/bphoto/A5Ky-6s0kl9i9c3v3p_OIA/o.jpg"),
            MenuItem(name: "Saffron Rice", description: "Basmati rice cooked with saffron", price: 5.0, imageUrl: "https://s3-media1.fl.yelpcdn.com/bphoto/A5Ky-6s0kl9i9c3v3p_OIA/o.jpg"),
            MenuItem(name: "Mixed Green Salad", description: "Fresh garden vegetables", price: 8.0, imageUrl: "https://s3-media1.fl.yelpcdn.com/bphoto/A5Ky-6s0kl9i9c3v3p_OIA/o.jpg"),
            MenuItem(name: "Butter Chicken", description: "Classic butter chicken in tomato gravy", price: 22.0, imageUrl: "https://s3-media1.fl.yelpcdn.com/bphoto/A5Ky-6s0kl9i9c3v3p_OIA/o.jpg")
        ]
        uploadItems(natrajItems, to: "12")
        
        // 2. Desi Laddu House (ID: 2)
        let laddu = Restaurant(id: "2", name: "Desi Laddu House", cuisine: "Sweets", rating: 4.8, deliveryTime: "20 min", imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/Kaju_katli_sweet.jpg/1200px-Kaju_katli_sweet.jpg", address: "456 Sweet St", latitude: 37.7849, longitude: -122.4094, phone: "555-000-0002")
        
        saveRestaurant(laddu)
        
        let ladduItems = [
            MenuItem(name: "Kaju Barfi", description: "Indulge in the heavenly sweetness of kaju barfi", price: 42.0, imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/Kaju_katli_sweet.jpg/1200px-Kaju_katli_sweet.jpg"),
            MenuItem(name: "Motichoor Laddu", description: "Tiny chickpea flour pearls fried and soaked in syrup", price: 12.0, imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/Kaju_katli_sweet.jpg/1200px-Kaju_katli_sweet.jpg"),
            MenuItem(name: "Samosa", description: "Fried pastry with savory filling", price: 5.0, imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/Kaju_katli_sweet.jpg/1200px-Kaju_katli_sweet.jpg")
        ]
        uploadItems(ladduItems, to: "2")
    }
    
    private func saveRestaurant(_ restaurant: Restaurant) {
        guard let id = restaurant.id else { return }
        do {
            try db.collection("restaurants").document(id).setData(from: restaurant)
            print("Saved restaurant \(restaurant.name)")
        } catch {
            print("Error saving restaurant: \(error)")
        }
    }
    
    private func uploadItems(_ items: [MenuItem], to restaurantId: String) {
        let collection = db.collection("restaurants").document(restaurantId).collection("menu_items")
        
        for item in items {
            do {
                let _ = try collection.addDocument(from: item)
                print("Added \(item.name) to restaurant \(restaurantId)")
            } catch {
                print("Error adding item: \(error)")
            }
        }
    }
    
    func seedTestOrder() {
        print("Seeding test order...")
        let restaurantInfo = RestaurantInfo(
            id: "12",
            name: "Natraj Restaurant",
            address: "12 Teaberry Lane, Rancho Santa Margarita, CA 92688",
            latitude: 33.6409,
            longitude: -117.6031,
            imageUrl: "https://s3-media1.fl.yelpcdn.com/bphoto/A5Ky-6s0kl9i9c3v3p_OIA/o.jpg"
        )
        
        let address = DeliveryAddress(
            fullAddress: "12 Teaberry Lane, Rancho Santa Margarita, CA 92688",
            street: "12 Teaberry Lane",
            city: "Rancho Santa Margarita",
            state: "CA",
            zipCode: "92688",
            latitude: 33.6409,
            longitude: -117.6031
        )
        
        let items = [
            OrderItem(menuItemId: "1", name: "Garlic Naan", price: 5.0, quantity: 2, options: nil)
        ]
        
        let order = Order(
            orderId: "TEST_ORDER_1",
            customerId: "TEST_CUSTOMER",
            customerName: "Test User",
            customerEmail: "test@example.com",
            deliveryAddress: address,
            deliveryInstructions: "Leave at door",
            restaurant: restaurantInfo,
            items: items,
            itemsCount: 2,
            subtotal: 10.0,
            deliveryFee: 5.0,
            serviceFee: 2.0,
            priorityFee: 0.0,
            smallOrderFee: 0.0,
            tax: 1.0,
            total: 18.0,
            status: "Placed",
            placedAt: Int64(Date().timeIntervalSince1970 * 1000)
        )
        
        do {
            try db.collection("orders").document(order.orderId).setData(from: order)
            print("Seeded test order")
        } catch {
            print("Error seeding order: \(error)")
        }
    }
}
