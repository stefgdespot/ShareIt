import Foundation
import SwiftData

@MainActor
@Observable
final class AddItemViewModel {
    enum AlertType: Identifiable, Hashable {
        case noCategory
        case noStatus
        case error(String)
        
        var id: Self { self }
    }
    
    private let context: ModelContext
    
    var title = ""
    var details = ""
    var category: ItemCategory?
    var status: ItemStatus?
    var alert: AlertType?
    
    init(context: ModelContext) {
        self.context = context
    }
    
    var isFormValid: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !details.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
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
        
        let item = Item(title: title, details: details, category: category, status: status)
        
        do {
            context.insert(item)
            try context.save()
        } catch {
            alert = .error(error.localizedDescription)
        }
    }
}
