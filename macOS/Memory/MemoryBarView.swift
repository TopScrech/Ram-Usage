import SwiftUI

struct MemoryBarView: View {
    @Environment(RamVM.self) private var vm
    
    private var segments: [(value: Double, color: Color)] {
        [
            (vm.appMemory, .blue),
            (vm.wired, .orange),
            (vm.compressed, .purple)
        ]
    }
    
    var body: some View {
        let segments = segments
        let total = vm.total
        
        Canvas { context, size in
            guard total > 0 else {
                return
            }
            
            let gap = 1.0
            var x = 0.0
            
            for segment in segments {
                let width = size.width * segment.value / total
                let rect = CGRect(x: x, y: 0, width: max(width - gap, 0), height: size.height)
                
                context.fill(Path(rect), with: .color(segment.color))
                x += width
            }
        }
        .frame(height: 10)
        .background(.quaternary)
        .clipShape(.capsule)
        .accessibilityHidden(true)
    }
}
