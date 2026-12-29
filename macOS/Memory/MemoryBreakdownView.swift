import SwiftUI

struct MemoryBreakdownView: View {
    @Environment(RamVM.self) private var vm
    
    var body: some View {
        VStack(spacing: 8) {
            MemoryRowView("App", value: vm.appMemoryString, color: .blue)
            
            MemoryRowView("Wired", value: vm.wiredString, color: .orange)
            
            MemoryRowView("Compressed", value: vm.compressedString, color: .purple)
            
            Divider()
                .padding(.vertical, 4)
            
            MemoryRowView("Free", value: vm.freeString)
            
            MemoryRowView("Cache", value: vm.cachedFilesString)
        }
    }
}
