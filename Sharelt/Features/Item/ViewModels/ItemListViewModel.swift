import Foundation

@MainActor
@Observable
final class ItemListViewModel {
    var items: [Item] = []
    
    init() {
        fetchItems()
    }
    
    func fetchItems() {
        items = [
            .init(title: "Værktøj", description: "Dette er et værktøj som bruges til at vises.", category: .tools, status: .available),
            .init(title: "Projektorer", description: "Dette er projektorer som bruges til at vises.", category: .projector, status: .available),
            .init(title: "Firmacykler", description: "Dette er firmacykler som man kan cykle på, og det bruges til at vises.", category: .bikes, status: .borrowed),
            .init(title: "Ledige parkeringspladser", description: "Dette er ledige parkeringspladser som bruges til at vises.", category: .parkingSpots, status: .available)
        ]
    }
}
