import Foundation
import ServiceManagement

@MainActor
class Settings: ObservableObject {
    @Published var launchAtStartup: Bool {
        didSet {
            UserDefaults.standard.set(launchAtStartup, forKey: "launchAtStartup")
            updateLaunchAtStartup()
        }
    }
    
    @Published var idleBreakTimer: IdleBreakTimer {
        didSet {
            UserDefaults.standard.set(idleBreakTimer.rawValue, forKey: "idleBreakTimer")
        }
    }
    
    private let bundleIdentifier = Bundle.main.bundleIdentifier ?? "com.swiftninjadev.NotAFK"
    
    init() {
        self.launchAtStartup = UserDefaults.standard.bool(forKey: "launchAtStartup")
        
        let timerValue = UserDefaults.standard.double(forKey: "idleBreakTimer")
        self.idleBreakTimer = IdleBreakTimer(rawValue: timerValue) ?? .default
        
        if launchAtStartup {
            updateLaunchAtStartup()
        }
    }
    
    private func updateLaunchAtStartup() {
        if launchAtStartup {
            try? SMAppService.mainApp.register()
        } else {
            try? SMAppService.mainApp.unregister()
        }
    }
}