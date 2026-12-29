import SwiftUI

struct HomeFooterView: View {
    @Environment(\.openSettings) private var openSettings
    
    var body: some View {
        HStack {
            Button("Settings", systemImage: "gear", action: showSettings)
                .keyboardShortcut(",")
            
            Spacer()
            
            Button("Quit", systemImage: "power", action: quit)
                .keyboardShortcut("q")
        }
    }
    
    private func showSettings() {
        // A menu bar app isn't active by default, so its window would open behind others
        NSApplication.shared.activate()
        openSettings()
    }
    
    private func quit() {
        NSApplication.shared.terminate(nil)
    }
}
