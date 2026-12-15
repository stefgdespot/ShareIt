import Foundation

enum ItemCategory: CaseIterable, Codable {
    case tools
    case projector
    case bikes
    case parkingSpots
    
    var title: String {
        switch self {
        case .tools: return "Værktøjer"
        case .projector: return "Projektorer"
        case .bikes: return "Firmacykler"
        case .parkingSpots: return "Ledige parkeringspladser"
        }
    }
}
