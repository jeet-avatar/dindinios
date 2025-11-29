import Foundation
import FirebaseFirestore

public struct Order: Identifiable, Codable {
    public var id: String?
    public var orderId: String
    public var customerId: String
    public var customerName: String
    public var customerPhone: String?
    public var customerEmail: String
    
    public var deliveryAddress: DeliveryAddress
    public var deliveryInstructions: String
    
    public var restaurant: RestaurantInfo
    
    public var items: [OrderItem]
    public var itemsCount: Int
    
    public var subtotal: Double
    public var deliveryFee: Double
    public var serviceFee: Double
    public var priorityFee: Double
    public var smallOrderFee: Double
    public var tax: Double
    public var total: Double
    
    public var status: String
    public var placedAt: Int64
    public var acceptedAt: Int64?
    public var preparedAt: Int64?
    public var pickedUpAt: Int64?
    public var deliveredAt: Int64?
    
    public var estimatedDeliveryTime: Int64?
    
    // Driver Info
    public var driverId: String?
    public var driverName: String?
    public var driverPhone: String?
    
    enum CodingKeys: String, CodingKey {
        case id, orderId, customerId, customerName, customerPhone, customerEmail
        case deliveryAddress, deliveryInstructions, restaurant, items, itemsCount
        case subtotal, deliveryFee, serviceFee, priorityFee, smallOrderFee, tax, total
        case status, placedAt, acceptedAt, preparedAt, pickedUpAt, deliveredAt
        case estimatedDeliveryTime, driverId, driverName, driverPhone
    }
    
    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        id = try container.decodeIfPresent(String.self, forKey: .id)
        orderId = try container.decodeIfPresent(String.self, forKey: .orderId) ?? ""
        customerId = try container.decodeIfPresent(String.self, forKey: .customerId) ?? ""
        customerName = try container.decodeIfPresent(String.self, forKey: .customerName) ?? ""
        customerPhone = try container.decodeIfPresent(String.self, forKey: .customerPhone)
        customerEmail = try container.decodeIfPresent(String.self, forKey: .customerEmail) ?? ""
        
        deliveryAddress = try container.decodeIfPresent(DeliveryAddress.self, forKey: .deliveryAddress) ?? DeliveryAddress()
        deliveryInstructions = try container.decodeIfPresent(String.self, forKey: .deliveryInstructions) ?? ""
        restaurant = try container.decodeIfPresent(RestaurantInfo.self, forKey: .restaurant) ?? RestaurantInfo()
        items = try container.decodeIfPresent([OrderItem].self, forKey: .items) ?? []
        itemsCount = try container.decodeIfPresent(Int.self, forKey: .itemsCount) ?? 0
        
        subtotal = try container.decodeIfPresent(Double.self, forKey: .subtotal) ?? 0.0
        deliveryFee = try container.decodeIfPresent(Double.self, forKey: .deliveryFee) ?? 0.0
        serviceFee = try container.decodeIfPresent(Double.self, forKey: .serviceFee) ?? 0.0
        priorityFee = try container.decodeIfPresent(Double.self, forKey: .priorityFee) ?? 0.0
        smallOrderFee = try container.decodeIfPresent(Double.self, forKey: .smallOrderFee) ?? 0.0
        tax = try container.decodeIfPresent(Double.self, forKey: .tax) ?? 0.0
        total = try container.decodeIfPresent(Double.self, forKey: .total) ?? 0.0
        
        status = try container.decodeIfPresent(String.self, forKey: .status) ?? "Placed"
        placedAt = try container.decodeIfPresent(Int64.self, forKey: .placedAt) ?? Int64(Date().timeIntervalSince1970 * 1000)
        acceptedAt = try container.decodeIfPresent(Int64.self, forKey: .acceptedAt)
        preparedAt = try container.decodeIfPresent(Int64.self, forKey: .preparedAt)
        pickedUpAt = try container.decodeIfPresent(Int64.self, forKey: .pickedUpAt)
        deliveredAt = try container.decodeIfPresent(Int64.self, forKey: .deliveredAt)
        
        // Custom decoding for estimatedDeliveryTime
        if let timeInt = try? container.decode(Int64.self, forKey: .estimatedDeliveryTime) {
            estimatedDeliveryTime = timeInt
        } else if let timeStr = try? container.decode(String.self, forKey: .estimatedDeliveryTime), let timeInt = Int64(timeStr) {
            estimatedDeliveryTime = timeInt
        } else {
            estimatedDeliveryTime = nil
        }
        
        driverId = try container.decodeIfPresent(String.self, forKey: .driverId)
        driverName = try container.decodeIfPresent(String.self, forKey: .driverName)
        driverPhone = try container.decodeIfPresent(String.self, forKey: .driverPhone)
    }
    
    public init(id: String? = nil, orderId: String, customerId: String, customerName: String, customerPhone: String? = nil, customerEmail: String, deliveryAddress: DeliveryAddress, deliveryInstructions: String, restaurant: RestaurantInfo, items: [OrderItem], itemsCount: Int, subtotal: Double, deliveryFee: Double, serviceFee: Double, priorityFee: Double, smallOrderFee: Double, tax: Double, total: Double, status: String, placedAt: Int64, estimatedDeliveryTime: Int64? = nil, driverId: String? = nil, driverName: String? = nil, driverPhone: String? = nil) {
        self.id = id
        self.orderId = orderId
        self.customerId = customerId
        self.customerName = customerName
        self.customerPhone = customerPhone
        self.customerEmail = customerEmail
        self.deliveryAddress = deliveryAddress
        self.deliveryInstructions = deliveryInstructions
        self.restaurant = restaurant
        self.items = items
        self.itemsCount = itemsCount
        self.subtotal = subtotal
        self.deliveryFee = deliveryFee
        self.serviceFee = serviceFee
        self.priorityFee = priorityFee
        self.smallOrderFee = smallOrderFee
        self.tax = tax
        self.total = total
        self.status = status
        self.placedAt = placedAt
        self.estimatedDeliveryTime = estimatedDeliveryTime
        self.driverId = driverId
        self.driverName = driverName
        self.driverPhone = driverPhone
    }
    
    public init() {
        self.orderId = UUID().uuidString
        self.customerId = ""
        self.customerName = ""
        self.customerEmail = ""
        self.deliveryAddress = DeliveryAddress()
        self.deliveryInstructions = ""
        self.restaurant = RestaurantInfo()
        self.items = []
        self.itemsCount = 0
        self.subtotal = 0.0
        self.deliveryFee = 0.0
        self.serviceFee = 0.0
        self.priorityFee = 0.0
        self.smallOrderFee = 0.0
        self.tax = 0.0
        self.total = 0.0
        self.status = "Placed"
        self.placedAt = Int64(Date().timeIntervalSince1970 * 1000)
    }
}

public struct DeliveryAddress: Codable {
    public var fullAddress: String
    public var street: String
    public var city: String
    public var state: String
    public var zipCode: String
    public var latitude: Double
    public var longitude: Double
    public var landmark: String?
    
    public init(fullAddress: String = "", street: String = "", city: String = "", state: String = "", zipCode: String = "", latitude: Double = 0.0, longitude: Double = 0.0, landmark: String? = nil) {
        self.fullAddress = fullAddress
        self.street = street
        self.city = city
        self.state = state
        self.zipCode = zipCode
        self.latitude = latitude
        self.longitude = longitude
        self.landmark = landmark
    }
}

public struct RestaurantInfo: Codable {
    public var id: String
    public var name: String
    public var address: String
    public var latitude: Double
    public var longitude: Double
    public var imageUrl: String
    
    public init(id: String = "", name: String = "", address: String = "", latitude: Double = 0.0, longitude: Double = 0.0, imageUrl: String = "") {
        self.id = id
        self.name = name
        self.address = address
        self.latitude = latitude
        self.longitude = longitude
        self.imageUrl = imageUrl
    }
}

public struct OrderItem: Codable, Identifiable {
    public var id: String
    public var menuItemId: String
    public var name: String
    public var price: Double
    public var quantity: Int
    public var options: [String]?
    
    public init(id: String = UUID().uuidString, menuItemId: String, name: String, price: Double, quantity: Int, options: [String]? = nil) {
        self.id = id
        self.menuItemId = menuItemId
        self.name = name
        self.price = price
        self.quantity = quantity
        self.options = options
    }
}
