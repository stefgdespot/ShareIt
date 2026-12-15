import Foundation
import SwiftData

@MainActor
@Observable
final class ItemListViewModel {
    enum AlertType: Identifiable, Hashable {
        case error(String)
        
        var id: Self { self }
    }
    
    private let context: ModelContext
    
    var alert: AlertType?
    
    init(context: ModelContext) {
        self.context = context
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
