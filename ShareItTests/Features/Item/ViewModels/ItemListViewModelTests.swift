import Testing
import SwiftData
@testable import ShareIt

struct ItemListViewModelTests {

    @Test("deleteItem removes item.")
    func deleteItemRemovesItem() throws {
        let container = try ModelContainer(
            for: Item.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        let context = container.mainContext
        let vm = ItemListViewModel(context: context)
        
        let item = Item.mockItem
        context.insert(item)
        try context.save()
        
        vm.deleteItem(item: item)
        
        let items: [Item] = try context.fetch(FetchDescriptor())
        
        #expect(items.count == 0)
    }
}
