import Testing
import SwiftData
@testable import ShareIt

struct ItemDetailsViewModelTests {

    @Test("Form is valid when all fields are filled.")
    func formIsValidWhenAllFieldsAreFilled() throws {
        let container = try ModelContainer(
            for: Item.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        let vm = ItemDetailsViewModel(context: container.mainContext, item: .mockItem)
        
        #expect(vm.isFormValid)
    }
    
    @Test("Form is not valid when title is empty.")
    func formIsNotValidWhenTitleIsEmpty() throws {
        let container = try ModelContainer(
            for: Item.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        
        let item = Item(
            title: "",
            details: "Beskrivelse",
            category: .tools,
            status: .available
        )
        
        let vm = ItemDetailsViewModel(context: container.mainContext, item: item)
        
        #expect(!vm.isFormValid)
    }
    
    @Test("Form is not valid when description is empty.")
    func formIsNotValidWhenDescriptionIsEmpty() throws {
        let container = try ModelContainer(
            for: Item.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        
        let item = Item(
            title: "Værktøjer",
            details: "",
            category: .tools,
            status: .available
        )
        
        let vm = ItemDetailsViewModel(context: container.mainContext, item: item)
        
        #expect(!vm.isFormValid)
    }
    
    @Test("editItem updates item.")
    func editItemUpdatesItem() throws {
        let container = try ModelContainer(
            for: Item.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        let context = container.mainContext
        
        let item = Item.mockItem
        context.insert(item)
        try context.save()
        
        item.title = "Boremaskine"
        item.status = .borrowed
        
        let vm = ItemDetailsViewModel(context: context, item: item)
        
        vm.editItem()
        
        let items: [Item] = try context.fetch(FetchDescriptor())
        
        #expect(items.first?.title == "Boremaskine")
        #expect(items.first?.status == .borrowed)
        #expect(!context.hasChanges)
    }

    @Test("deleteItem deletes item.")
    func deleteItemDeletesItem() throws {
        let container = try ModelContainer(
            for: Item.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        let context = container.mainContext
        
        let item = Item.mockItem
        context.insert(item)
        try context.save()
        
        let vm = ItemDetailsViewModel(context: context, item: item)
        
        vm.deleteItem()
        
        let items: [Item] = try context.fetch(FetchDescriptor())
        
        #expect(items.count == 0)
    }
}
