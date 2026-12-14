import Testing
@testable import Sharelt

struct AddItemViewModelTests {

    @Test("Form is valid when all fields are filled.")
    func formIsValidWhenAllFieldsAreFilled() {
        let vm = AddItemViewModel(itemStore: ItemStore())
        vm.title = "Værktøj"
        vm.description = "Dette er et værktøj som bruges til at vises."
        vm.category = .tools
        vm.status = .available
        
        #expect(vm.isFormValid)
    }
    
    @Test("Form is not valid when title is empty.")
    func formIsNotValidWhenTitleIsEmpty() {
        let vm = AddItemViewModel(itemStore: ItemStore())
        vm.description = "Dette er et værktøj som bruges til at vises."
        vm.category = .tools
        vm.status = .available
        
        #expect(!vm.isFormValid)
    }
    
    @Test("Form is not valid when description is empty.")
    func formIsNotValidWhenDescriptionIsEmpty() {
        let vm = AddItemViewModel(itemStore: ItemStore())
        vm.title = "Værktøj"
        vm.category = .tools
        vm.status = .available
        
        #expect(!vm.isFormValid)
    }
    
    @Test("Form is not valid when category is nil.")
    func formIsNotValidWhenCategoryIsNil() {
        let vm = AddItemViewModel(itemStore: ItemStore())
        vm.title = "Værktøj"
        vm.description = "Dette er et værktøj som bruges til at vises."
        vm.status = .available
        
        #expect(!vm.isFormValid)
    }
    
    @Test("Form is not valid when status is nil.")
    func formIsNotValidWhenStatusIsNil() {
        let vm = AddItemViewModel(itemStore: ItemStore())
        vm.title = "Værktøj"
        vm.description = "Dette er et værktøj som bruges til at vises."
        vm.category = .tools
        
        #expect(!vm.isFormValid)
    }
    
    @Test("addItem shows noCategory alert when category is nil and does not add item.")
    func addItemShowsNoCategoryAlertWhenCategoryIsNilAndDoesNotAddItem() {
        let store = ItemStore()
        let vm = AddItemViewModel(itemStore: store)
        vm.title = "Værktøj"
        vm.description = "Dette er et værktøj som bruges til at vises."
        vm.status = .available
        
        vm.addItem()
        
        #expect(vm.alert == .noCategory)
        #expect(store.items.count == 0)
    }
    
    @Test("addItem shows noStatus alert when status is nil and does not add item.")
    func addItemShowsNoStatusAlertWhenStatusIsNilAndDoesNotAddItem() {
        let store = ItemStore()
        let vm = AddItemViewModel(itemStore: store)
        vm.title = "Værktøj"
        vm.description = "Dette er et værktøj som bruges til at vises."
        vm.category = .tools
        
        vm.addItem()
        
        #expect(vm.alert == .noStatus)
        #expect(store.items.count == 0)
    }
    
    @Test("addItem adds item when all fields are filled.")
    func addItemAddsItemWhenAllFieldsAreFilled() {
        let store = ItemStore()
        let vm = AddItemViewModel(itemStore: store)
        vm.title = "Værktøj"
        vm.description = "Dette er et værktøj som bruges til at vises."
        vm.category = .tools
        vm.status = .available
        
        vm.addItem()
        
        #expect(store.items.count == 1)
    }
}
