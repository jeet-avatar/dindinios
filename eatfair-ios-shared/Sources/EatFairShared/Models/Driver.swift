import Foundation
import FirebaseFirestore

public struct Driver: Identifiable, Codable {
    @DocumentID public var id: String?
    public var name: String
    public var email: String
    public var phone: String
    public var vehicleType: String // Car, Bike, Scooter
    public var licensePlate: String
    public var isOnline: Bool
    public var currentLatitude: Double
    public var currentLongitude: Double
    
    public init(id: String? = nil, name: String, email: String, phone: String, vehicleType: String, licensePlate: String, isOnline: Bool, currentLatitude: Double, currentLongitude: Double) {
        self.id = id
        self.name = name
        self.email = email
        self.phone = phone
        self.vehicleType = vehicleType
        self.licensePlate = licensePlate
        self.isOnline = isOnline
        self.currentLatitude = currentLatitude
        self.currentLongitude = currentLongitude
    }
}
