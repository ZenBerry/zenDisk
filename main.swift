import Cocoa

class AppDelegate: NSObject, NSApplicationDelegate {
    var item: NSStatusItem!
    var timer: Timer?
    
    func applicationDidFinishLaunching(_ n: Notification) {
        ProcessInfo.processInfo.disableAutomaticTermination("Status bar app")
        item = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        updateFreeSpace()
        timer = Timer.scheduledTimer(withTimeInterval: 60.0, repeats: true) { _ in
            self.updateFreeSpace()
        }
    }
    
    func updateFreeSpace() {
        let url = URL(fileURLWithPath: NSHomeDirectory())
        do {
            let values = try url.resourceValues(forKeys: [.volumeAvailableCapacityKey, .volumeTotalCapacityKey])
            if let freeBytes = values.volumeAvailableCapacity, let totalBytes = values.volumeTotalCapacity {
                let freeGB = Double(freeBytes) / (1024 * 1024 * 1024)
                // let totalGB = Double(totalBytes) / (1024 * 1024 * 1024)
                // let title = String(freeGB)
                let ttt = String(format: "%.2f", freeGB)
                
                item.button?.title = ttt
                // print("Set title: \(title)")
            } else {
                item.button?.title = "Unknown"
                print("Unknown capacity")
            }
        } catch {
            item.button?.title = "Error"
            print("Error: \(error)")
        }
    }
}

let app = NSApplication.shared
app.setActivationPolicy(.accessory)
let delegate = AppDelegate()
app.delegate = delegate
app.run()