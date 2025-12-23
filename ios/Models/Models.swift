import Foundation

struct Transaction: Identifiable, Codable {
    let id: UUID?
    let userId: UUID
    let date: Date
    let amount: Double
    let currency: String
    let categoryId: UUID?
    let paymentMethod: String?
    let description: String?
    let remark: String?
    var imageUrl: String?
    let isRecurring: Bool
    
    enum CodingKeys: String, CodingKey {
        case id, userId = "user_id", date, amount, currency, categoryId = "category_id", paymentMethod = "payment_method", description, remark, imageUrl = "image_url", isRecurring = "is_recurring"
    }
}

struct SpendingCategory: Identifiable, Codable, Hashable {
    let id: UUID?
    let userId: UUID
    let name: String
    let parentId: UUID?
    let icon: String // SF Symbol name
    let color: String // Hex string
    
    enum CodingKeys: String, CodingKey {
        case id, userId = "user_id", name, parentId = "parent_id", icon, color
    }
}

struct ExchangeRate: Codable {
    let pair: String
    let rate: Double
    let updatedAt: Date
    
    enum CodingKeys: String, CodingKey {
        case pair, rate, updatedAt = "updated_at"
    }
}
