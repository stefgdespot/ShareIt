import Foundation

@MainActor
@Observable
final class ItemStore {
    var items: [Item] = []
}
