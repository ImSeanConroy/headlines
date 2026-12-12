//
//  Models.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

enum Impact: String, Codable {
    case high
    case medium
    case low
}

extension Impact {
    var color: Color {
        switch self {
        case .high:   Color("ImpactHigh")
        case .medium: Color("ImpactMedium")
        case .low:    Color("ImpactLow")
        }
    }
    
    var icon: String {
        switch self {
        case .high:   "exclamationmark.triangle"
        case .medium: "exclamationmark.circle"
        case .low:    "checkmark.circle"
        }
    }
}
