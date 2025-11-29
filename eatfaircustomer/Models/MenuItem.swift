import FirebaseFirestore

struct MenuItem: Identifiable, Codable, Sendable {
    @DocumentID var id: String?
    var name: String
    var description: String
    var price: Double
    var imageUrl: String?
    var selectedSpiceLevel: String? // For cart selection
}
