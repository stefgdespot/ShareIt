import Testing
import SwiftData
@testable import ShareIt

struct AddItemViewModelTests {

    @Test("Form is valid when all fields are filled.")
    func formIsValidWhenAllFieldsAreFilled() throws {
        let container = try ModelContainer(
            for: Item.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        let vm = AddItemViewModel(context: container.mainContext)
        vm.title = "Værktøj"
        vm.details = "Dette er et værktøj som bruges til at vises."
        vm.category = .tools
        vm.status = .available
        
        #expect(vm.isFormValid)
    }
    
    @Test("Form is not valid when title is empty.")
    func formIsNotValidWhenTitleIsEmpty() throws {
        let container = try ModelContainer(
            for: Item.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        let vm = AddItemViewModel(context: container.mainContext)
        vm.details = "Dette er et værktøj som bruges til at vises."
        vm.category = .tools
        vm.status = .available
        
        #expect(!vm.isFormValid)
    }
    
    @Test("Form is not valid when description is empty.")
    func formIsNotValidWhenDescriptionIsEmpty() throws {
        let container = try ModelContainer(
            for: Item.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        let vm = AddItemViewModel(context: container.mainContext)
        vm.title = "Værktøj"
        vm.category = .tools
        vm.status = .available
        
        #expect(!vm.isFormValid)
    }
    
    @Test("Form is not valid when category is nil.")
    func formIsNotValidWhenCategoryIsNil() throws {
        let container = try ModelContainer(
            for: Item.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        let vm = AddItemViewModel(context: container.mainContext)
        vm.title = "Værktøj"
        vm.details = "Dette er et værktøj som bruges til at vises."
        vm.status = .available
        
        #expect(!vm.isFormValid)
    }
    
    @Test("Form is not valid when status is nil.")
    func formIsNotValidWhenStatusIsNil() throws {
        let container = try ModelContainer(
            for: Item.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        let vm = AddItemViewModel(context: container.mainContext)
        vm.title = "Værktøj"
        vm.details = "Dette er et værktøj som bruges til at vises."
        vm.category = .tools
        
        #expect(!vm.isFormValid)
    }
    
    @Test("addItem shows noCategory alert when category is nil and does not add item.")
    func addItemShowsNoCategoryAlertWhenCategoryIsNilAndDoesNotAddItem() throws {
        let container = try ModelContainer(
            for: Item.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        let vm = AddItemViewModel(context: container.mainContext)
        vm.title = "Værktøj"
        vm.details = "Dette er et værktøj som bruges til at vises."
        vm.status = .available
        
        vm.addItem()
        
        let items: [Item] = try container.mainContext.fetch(FetchDescriptor())
        
        #expect(vm.alert == .noCategory)
        #expect(items.count == 0)
    }
    
    @Test("addItem shows noStatus alert when status is nil and does not add item.")
    func addItemShowsNoStatusAlertWhenStatusIsNilAndDoesNotAddItem() throws {
        let container = try ModelContainer(
            for: Item.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        let vm = AddItemViewModel(context: container.mainContext)
        vm.title = "Værktøj"
        vm.details = "Dette er et værktøj som bruges til at vises."
        vm.category = .tools
        
        vm.addItem()
        
        let items: [Item] = try container.mainContext.fetch(FetchDescriptor())
        
        #expect(vm.alert == .noStatus)
        #expect(items.count == 0)
    }
    
    @Test("addItem adds item when all fields are filled.")
    func addItemAddsItemWhenAllFieldsAreFilled() throws {
        let container = try ModelContainer(
            for: Item.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        let vm = AddItemViewModel(context: container.mainContext)
        vm.title = "Værktøj"
        vm.details = "Dette er et værktøj som bruges til at vises."
        vm.category = .tools
        vm.status = .available
        
        vm.addItem()
        
        let items: [Item] = try container.mainContext.fetch(FetchDescriptor())
        
        #expect(items.count == 1)
    }
}
