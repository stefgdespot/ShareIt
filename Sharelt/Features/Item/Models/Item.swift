import Foundation

struct Item: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let category: ItemCategory
    let status: ItemStatus
}
