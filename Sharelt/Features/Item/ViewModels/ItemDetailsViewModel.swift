import Foundation

@MainActor
@Observable
final class ItemDetailsViewModel {
    private let itemStore: ItemStore
    
    init(itemStore: ItemStore) {
        self.itemStore = itemStore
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
