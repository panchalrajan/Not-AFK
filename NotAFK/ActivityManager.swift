import Foundation
import IOKit.pwr_mgt
import CoreGraphics

@MainActor
class ActivityManager: ObservableObject {
    @Published var isKeepAwakeActive = false
    @Published var isKeepActiveActive = false
    
    private var powerAssertion: IOPMAssertionID = 0
    private var mouseTimer: Timer?
    private var settings: Settings
    private var moveLeft = true
    
    init(settings: Settings) {
        self.settings = settings
    }
    
    func toggleKeepAwake() {
        if isKeepAwakeActive {
            stopKeepAwake()
        } else {
            startKeepAwake()
        }
    }
    
    func toggleKeepActive() {
        if isKeepActiveActive {
            stopKeepActive()
        } else {
            startKeepActive()
        }
    }
    
    private func startKeepAwake() {
        let reasonForActivity = "NotAFK: User requested to stay awake" as CFString
        let result = IOPMAssertionCreateWithName(
            kIOPMAssertionTypeNoDisplaySleep as CFString,
            IOPMAssertionLevel(kIOPMAssertionLevelOn),
            reasonForActivity,
            &powerAssertion
        )
        
        if result == kIOReturnSuccess {
            isKeepAwakeActive = true
        }
    }
    
    private func stopKeepAwake() {
        if powerAssertion != 0 {
            IOPMAssertionRelease(powerAssertion)
            powerAssertion = 0
        }
        isKeepAwakeActive = false
    }
    
    private func startKeepActive() {
        startKeepAwake()
        
        mouseTimer = Timer.scheduledTimer(withTimeInterval: settings.idleBreakTimer.rawValue, repeats: true) { _ in
            Task { @MainActor in
                self.simulateMouseMovement()
            }
        }
        
        isKeepActiveActive = true
    }
    
    private func stopKeepActive() {
        mouseTimer?.invalidate()
        mouseTimer = nil
        
        // Always stop Keep Me Awake when Keep Me Active is turned off
        stopKeepAwake()
        
        isKeepActiveActive = false
    }
    
    private func simulateMouseMovement() {
        guard let currentLocation = CGEvent.mouseLocation else { return }
        
        let smallMovement: CGFloat = 1.0
        let direction: CGFloat = moveLeft ? -smallMovement : smallMovement
        
        let newLocation = CGPoint(
            x: currentLocation.x + direction,
            y: currentLocation.y
        )
        
        if let moveEvent = CGEvent(mouseEventSource: nil,
                                  mouseType: .mouseMoved,
                                  mouseCursorPosition: newLocation,
                                  mouseButton: .left) {
            moveEvent.post(tap: .cghidEventTap)
        }
        
        // Toggle direction for next movement
        moveLeft.toggle()
    }
    
    func updateTimerInterval() {
        if isKeepActiveActive {
            stopKeepActive()
            startKeepActive()
        }
    }
    
    deinit {
        Task { @MainActor in
            stopKeepActive()
            stopKeepAwake()
        }
    }
}

extension CGEvent {
    static var mouseLocation: CGPoint? {
        return CGEvent(source: nil)?.location
    }
}
