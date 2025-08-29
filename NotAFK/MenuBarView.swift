import SwiftUI

struct MenuBarView: View {
    @EnvironmentObject var activityManager: ActivityManager
    @EnvironmentObject var settings: Settings
    
    var statusText: String {
        if activityManager.isKeepActiveActive {
            return "Status: Keep Me Active (Every \(settings.idleBreakTimer.displayName))"
        } else if activityManager.isKeepAwakeActive {
            return "Status: Keep Me Awake"
        } else {
            return "Status: Inactive"
        }
    }
    
    var statusColor: Color {
        if activityManager.isKeepActiveActive {
            return .blue
        } else if activityManager.isKeepAwakeActive {
            return .green
        } else {
            return .secondary
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Status Display
            Text(statusText)
                .font(.caption)
                .foregroundColor(statusColor)
            Divider()
            
            // Keep Me Awake
            Button(action: {
                activityManager.toggleKeepAwake()
            }) {
                HStack {
                    Image(systemName: activityManager.isKeepAwakeActive ? "checkmark.circle.fill" : "circle")
                        .foregroundColor(activityManager.isKeepAwakeActive ? .green : .primary)
                    Text("Keep Me Awake")
                    Spacer()
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(PlainButtonStyle())
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            
            // Keep Me Active
            Button(action: {
                activityManager.toggleKeepActive()
            }) {
                HStack {
                    Image(systemName: activityManager.isKeepActiveActive ? "checkmark.circle.fill" : "circle")
                        .foregroundColor(activityManager.isKeepActiveActive ? .blue : .primary)
                    Text("Keep Me Active")
                    Spacer()
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(PlainButtonStyle())
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            
            // Idle Break Timer Submenu
            Menu {
                ForEach(IdleBreakTimer.allCases) { timer in
                    Button(action: {
                        settings.idleBreakTimer = timer
                        activityManager.updateTimerInterval()
                    }) {
                        HStack {
                            if settings.idleBreakTimer == timer {
                                Image(systemName: "checkmark")
                            }
                            Text(timer.displayName)
                        }
                    }
                }
            } label: {
                HStack {
                    Image(systemName: "clock")
                        .foregroundColor(.orange)
                    Text("Idle Break Timer")
                    Spacer()
                    Text(settings.idleBreakTimer.displayName)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Image(systemName: "chevron.right")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(PlainButtonStyle())
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            
            Divider()
                .padding(.horizontal, 8)
            
            // Launch at Startup
            Button(action: {
                settings.launchAtStartup.toggle()
            }) {
                HStack {
                    Image(systemName: settings.launchAtStartup ? "checkmark.circle.fill" : "circle")
                        .foregroundColor(settings.launchAtStartup ? .green : .primary)
                    Text("Launch at Startup")
                    Spacer()
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(PlainButtonStyle())
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            
            Divider()
                .padding(.horizontal, 8)
            
            // Quit
            Button(action: {
                NSApplication.shared.terminate(nil)
            }) {
                HStack {
                    Image(systemName: "power")
                        .foregroundColor(.red)
                    Text("Quit")
                    Spacer()
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(PlainButtonStyle())
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
        }
        .frame(width: 240)
    }
}

#Preview {
    MenuBarView()
        .environmentObject(ActivityManager(settings: Settings()))
        .environmentObject(Settings())
}
