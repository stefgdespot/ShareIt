import Testing
@testable import ShareIt

struct ItemListViewModelTests {

    @Test("fetchItems fetches 4 items and saves it on itemStore.items.")
    func fetchItemsFetches4ItemsAndSavesItOnItemStoreItems() {
        let store = ItemStore()
        let vm = ItemListViewModel(itemStore: store)
        
        vm.fetchItems()
        
        #expect(store.items.count == 4)
    }
}
