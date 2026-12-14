import Foundation

struct Item: Identifiable, Hashable {
    let id = UUID()
    var title: String
    var description: String
    var category: ItemCategory
    var status: ItemStatus
    
    static let mockItem: Item = .init(title: "Værktøj", description: "Dette er et værktøj som bruges til at vises.", category: .tools, status: .available)
}
