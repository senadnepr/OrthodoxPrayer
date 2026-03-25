import SwiftUI

enum AppTheme: String, CaseIterable, Identifiable {
    case system = "Системна"
    case light = "Світла"
    case dark = "Темна"
    
    var id: String { self.rawValue }
    
    var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }
}
