import Foundation
import FirebaseFirestore

public struct Restaurant: Identifiable, Codable {
    @DocumentID public var id: String?
    public var name: String
    public var cuisine: String
    public var rating: Double
    public var deliveryTime: String // e.g. "30-45"
    public var imageUrl: String
    public var address: String
    public var latitude: Double
    public var longitude: Double
    public var phone: String
    
    // Additional fields for Restaurant App profile
    public var street: String?
    public var unit: String?
    public var city: String?
    public var state: String?
    public var zipCode: String?
    public var instructions: String?
    
    public init(id: String? = nil, name: String, cuisine: String, rating: Double, deliveryTime: String, imageUrl: String, address: String, latitude: Double, longitude: Double, phone: String) {
        self.id = id
        self.name = name
        self.cuisine = cuisine
        self.rating = rating
        self.deliveryTime = deliveryTime
        self.imageUrl = imageUrl
        self.address = address
        self.latitude = latitude
        self.longitude = longitude
        self.phone = phone
    }
    
    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        _id = try container.decode(DocumentID<String>.self, forKey: .id)
        name = try container.decodeIfPresent(String.self, forKey: .name) ?? "Unknown Restaurant"
        cuisine = try container.decodeIfPresent(String.self, forKey: .cuisine) ?? "General"
        rating = try container.decodeIfPresent(Double.self, forKey: .rating) ?? 0.0
        deliveryTime = try container.decodeIfPresent(String.self, forKey: .deliveryTime) ?? "30-45 min"
        imageUrl = try container.decodeIfPresent(String.self, forKey: .imageUrl) ?? ""
        address = try container.decodeIfPresent(String.self, forKey: .address) ?? ""
        latitude = try container.decodeIfPresent(Double.self, forKey: .latitude) ?? 0.0
        longitude = try container.decodeIfPresent(Double.self, forKey: .longitude) ?? 0.0
        phone = try container.decodeIfPresent(String.self, forKey: .phone) ?? ""
        
        street = try container.decodeIfPresent(String.self, forKey: .street)
        unit = try container.decodeIfPresent(String.self, forKey: .unit)
        city = try container.decodeIfPresent(String.self, forKey: .city)
        state = try container.decodeIfPresent(String.self, forKey: .state)
        zipCode = try container.decodeIfPresent(String.self, forKey: .zipCode)
        instructions = try container.decodeIfPresent(String.self, forKey: .instructions)
    }
    
    enum CodingKeys: String, CodingKey {
        case id
        case name, cuisine, rating, deliveryTime, imageUrl, address, latitude, longitude, phone
        case street, unit, city, state, zipCode, instructions
    }
}

public struct MenuItem: Identifiable, Codable {
    @DocumentID public var id: String?
    public var name: String
    public var description: String
    public var price: Double
    public var imageUrl: String
    public var isAvailable: Bool
    public var category: String?
    
    public init(id: String? = nil, name: String, description: String, price: Double, imageUrl: String, isAvailable: Bool = true, category: String? = nil) {
        self.id = id
        self.name = name
        self.description = description
        self.price = price
        self.imageUrl = imageUrl
        self.isAvailable = isAvailable
        self.category = category
    }
}
