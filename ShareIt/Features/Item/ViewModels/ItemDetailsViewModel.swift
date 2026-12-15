import Foundation
import SwiftData

@MainActor
@Observable
final class ItemDetailsViewModel {
    enum AlertType: Identifiable, Hashable {
        case error(String)
        
        var id: Self { self }
    }
    
    private let context: ModelContext
    
    var alert: AlertType?
    
    init(context: ModelContext) {
        self.context = context
    }
    
    func isFormValid(item: Item) -> Bool {
        !item.title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !item.details.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    func editItem(item: Item) {
        do {
            try context.save()
        } catch {
            alert = .error(error.localizedDescription)
        }
    }
    
    func deleteItem(item: Item) {
        do {
            context.delete(item)
            try context.save()
        } catch {
            alert = .error(error.localizedDescription)
        }
    }
}
