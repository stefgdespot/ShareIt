import Testing
@testable import ShareIt

struct ItemDetailsViewModelTests {

    @Test("Form is valid when all fields are filled.")
    func formIsValidWhenAllFieldsAreFilled() {
        let vm = ItemDetailsViewModel(itemStore: ItemStore())
        
        #expect(vm.isFormValid(item: .mockItem))
    }
    
    @Test("Form is not valid when title is empty.")
    func formIsNotValidWhenTitleIsEmpty() {
        let vm = ItemDetailsViewModel(itemStore: ItemStore())
        
        let item = Item(title: "", description: "Beskrivelse", category: .tools, status: .available)
        
        #expect(!vm.isFormValid(item: item))
    }
    
    @Test("Form is not valid when description is empty.")
    func formIsNotValidWhenDescriptionIsEmpty() {
        let vm = ItemDetailsViewModel(itemStore: ItemStore())
        
        let item = Item(title: "Værktøjer", description: "", category: .tools, status: .available)
        
        #expect(!vm.isFormValid(item: item))
    }
    
    @Test("editItem updates item.")
    func editItemUpdatesItem() {
        let store = ItemStore()
        let vm = ItemDetailsViewModel(itemStore: store)

        var item = Item.mockItem
        store.items = [item]

        item.title = "Boremaskine"
        item.status = .borrowed

        vm.editItem(item: item)

        #expect(store.items.first?.title == "Boremaskine")
        #expect(store.items.first?.status == .borrowed)
    }
    
    @Test("deleteItem deletes item.")
    func deleteItemDeletesItem() {
        let store = ItemStore()
        let vm = ItemDetailsViewModel(itemStore: store)
        
        store.items = [.mockItem]
        
        vm.deleteItem(item: .mockItem)
        
        #expect(store.items.count == 0)
    }
}
