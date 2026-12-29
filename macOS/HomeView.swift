import ScrechKit

struct HomeView: View {
    @Environment(RamVM.self) private var vm
    
    var body: some View {
        VStack(alignment: .leading) {
            MemorySummaryView()
            
            Divider()
                .padding(.vertical, 4)
            
            MemoryBreakdownView()
            
            Divider()
                .padding(.vertical, 4)
            
            Text("You can add a widget to your desktop")
                .caption()
                .secondary()
                .fixedSize(horizontal: false, vertical: true)
            
            HomeFooterView()
        }
        .padding()
        .task {
            await vm.keepUpdating()
        }
    }
}

#Preview {
    HomeView()
        .darkSchemePreferred()
        .environment(RamVM())
        .frame(width: 300)
}
