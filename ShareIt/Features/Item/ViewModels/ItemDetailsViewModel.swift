import Foundation
import SwiftData

@MainActor
@Observable
final class ItemDetailsViewModel {
    enum AlertType: Identifiable, Hashable {
        case deleteConfirmation
        case error(String)
        
        var id: Self { self }
    }
    
    private let context: ModelContext
    
    private let item: Item
    var title: String
    var details: String
    var category: ItemCategory
    var status: ItemStatus
    
    var alert: AlertType?
    
    init(context: ModelContext, item: Item) {
        self.context = context
        self.item = item
        title = item.title
        details = item.details
        category = item.category
        status = item.status
    }
    
    var isFormValid: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !details.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    func editItem() {
        item.title = title
        item.details = details
        item.category = category
        item.status = status
        
        do {
            try context.save()
        } catch {
            alert = .error(error.localizedDescription)
        }
    }
    
    func deleteItem() {
        do {
            context.delete(item)
            try context.save()
        } catch {
            alert = .error(error.localizedDescription)
        }
    }
}
