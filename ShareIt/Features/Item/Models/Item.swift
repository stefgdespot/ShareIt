import Foundation
import SwiftData

@Model
final class Item {
    var id: UUID
    var title: String
    var details: String
    var category: ItemCategory
    var status: ItemStatus
    
    init(title: String, details: String, category: ItemCategory, status: ItemStatus) {
        id = UUID()
        self.title = title
        self.details = details
        self.category = category
        self.status = status
    }
    
    static var mockItem: Item {
        Item(title: "Værktøj", details: "Dette er et værktøj som bruges til at vises.", category: .tools, status: .available)
    }
}
