import Foundation

@MainActor
@Observable
final class ItemDetailsViewModel {
    private let itemStore: ItemStore
    
    init(itemStore: ItemStore) {
        self.itemStore = itemStore
    }
    
    func isFormValid(item: Item) -> Bool {
        !item.title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !item.description.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    func editItem(item: Item) {
        if let index = itemStore.items.firstIndex(where: { $0.id == item.id }) {
            itemStore.items[index] = item
        }
    }
    
    func deleteItem(item: Item) {
        itemStore.items.removeAll(where: { $0.id == item.id })
    }
}
