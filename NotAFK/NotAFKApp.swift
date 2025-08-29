import SwiftUI

@main
struct NotAFKApp: App {
    @StateObject private var settings = Settings()
    @StateObject private var activityManager: ActivityManager
    
    init() {
        let settings = Settings()
        let activityManager = ActivityManager(settings: settings)
        self._settings = StateObject(wrappedValue: settings)
        self._activityManager = StateObject(wrappedValue: activityManager)
    }
    
    var body: some Scene {
        MenuBarExtra("NotAFK", systemImage: "eye") {
            MenuBarView()
                .environmentObject(activityManager)
                .environmentObject(settings)
        }
    }
}
