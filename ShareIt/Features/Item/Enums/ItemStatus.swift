import Foundation
import SwiftUI

enum ItemStatus: CaseIterable, Codable {
    case available
    case borrowed
    
    var title: String {
        switch self {
        case .available: return "Ledig"
        case .borrowed: return "Udlånt"
        }
    }
    
    var color: Color {
        switch self {
        case .available: return .green
        case .borrowed: return .orange
        }
    }
}
