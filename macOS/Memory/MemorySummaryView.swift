import ScrechKit

struct MemorySummaryView: View {
    @Environment(RamVM.self) private var vm
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text("Memory")
                    .headline()
                
                Spacer()
                
                Text(vm.usedPercentageString)
                    .monospacedDigit()
                    .secondary()
            }
            
            HStack(alignment: .lastTextBaseline) {
                Text(vm.usedString)
                    .title(.semibold, design: .rounded)
                    .monospacedDigit()
                
                Text("Used")
                    .secondary()
            }
            .accessibilityElement(children: .combine)
            
            MemoryBarView()
        }
    }
}
