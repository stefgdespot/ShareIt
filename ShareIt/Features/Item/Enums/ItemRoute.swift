import Foundation

enum ItemRoute: Hashable, Equatable {
    case addItem
    case itemDetails(Item)
}
