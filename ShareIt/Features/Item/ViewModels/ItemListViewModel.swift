import Foundation
import SwiftUI

@MainActor
@Observable
final class ItemListViewModel {
    private let itemStore: ItemStore
    
    init(itemStore: ItemStore) {
        self.itemStore = itemStore
        
        fetchItems()
    }
    
    func fetchItems() {
        itemStore.items = [
            .mockItem,
            .init(title: "Projektorer", description: "Dette er projektorer som bruges til at vises.", category: .projector, status: .available),
            .init(title: "Firmacykler", description: "Dette er firmacykler som man kan cykle på, og det bruges til at vises.", category: .bikes, status: .borrowed),
            .init(title: "Ledige parkeringspladser", description: "Dette er ledige parkeringspladser som bruges til at vises.", category: .parkingSpots, status: .available)
        ]
    }
    
    func deleteItem(indexSet: IndexSet) {
        itemStore.items.remove(atOffsets: indexSet)
    }
}
