import Cocoa

class AppDelegate: NSObject, NSApplicationDelegate {
    var statusItem: NSStatusItem!
    var timer: DispatchSourceTimer?

    func applicationDidFinishLaunching(_ notification: Notification) {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        statusItem.button?.title = "…"
        startTimer()
    }

    func applicationWillTerminate(_ notification: Notification) {
        timer?.cancel()
        timer = nil
    }

    func startTimer() {
        let q = DispatchQueue.main
        let t = DispatchSource.makeTimerSource(queue: q)
        t.schedule(deadline: .now(), repeating: 2.0)
        t.setEventHandler { [weak self] in
            self?.updateFreeSpace()
        }
        t.resume()
        timer = t
    }

    func updateFreeSpace() {
        guard let attrs = try? FileManager.default.attributesOfFileSystem(forPath: "/"),
              let free = attrs[.systemFreeSize] as? NSNumber else {
            DispatchQueue.main.async {
                self.statusItem.button?.title = "—"
            }
            return
        }

        let gb = Double(truncating: free) / 1_073_741_824.0
        let s = String(format: "%.2f GB", gb)
        DispatchQueue.main.async {
            self.statusItem.button?.title = s
        }
    }
}

let app = NSApplication.shared
app.setActivationPolicy(.accessory)   // ← REQUIRED
let delegate = AppDelegate()
app.delegate = delegate
app.run()
