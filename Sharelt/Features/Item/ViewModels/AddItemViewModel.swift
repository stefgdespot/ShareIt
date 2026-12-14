import Foundation

@MainActor
@Observable
final class AddItemViewModel {
    enum AlertType: Identifiable, Hashable {
        case noCategory
        case noStatus
        
        var id: Self { self }
    }
    
    private let itemStore: ItemStore
    
    var title = ""
    var description = ""
    var category: ItemCategory?
    var status: ItemStatus?
    var alert: AlertType?
    
    init(itemStore: ItemStore) {
        self.itemStore = itemStore
    }
    
    var isFormValid: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !description.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        category != nil &&
        status != nil
    }
    
    func addItem() {
        guard let category else {
            alert = .noCategory
            return
        }
        
        guard let status else {
            alert = .noStatus
            return
        }
        
        let item = Item(title: title, description: description, category: category, status: status)
        
        itemStore.items.insert(item, at: 0)
    }
}
