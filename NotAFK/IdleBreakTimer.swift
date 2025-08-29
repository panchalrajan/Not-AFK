import Foundation

enum IdleBreakTimer: Double, CaseIterable, Identifiable {
    case threeSeconds = 3.0
    case fiveSeconds = 5.0
    case tenSeconds = 10.0
    case twentySeconds = 20.0
    case thirtySeconds = 30.0
    case oneMinute = 60.0
    case twoMinutes = 120.0
    case fiveMinutes = 300.0
    
    var id: Double { rawValue }
    
    var displayName: String {
        switch self {
        case .threeSeconds:
            return "3 seconds"
        case .fiveSeconds:
            return "5 seconds"
        case .tenSeconds:
            return "10 seconds"
        case .twentySeconds:
            return "20 seconds"
        case .thirtySeconds:
            return "30 seconds"
        case .oneMinute:
            return "1 minute"
        case .twoMinutes:
            return "2 minutes"
        case .fiveMinutes:
            return "5 minutes"
        }
    }
    
    static var `default`: IdleBreakTimer {
        return .thirtySeconds
    }
}