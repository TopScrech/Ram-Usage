import ScrechKit

@main
struct RamUsage: App {
    @State private var vm = RamVM()
    
    var body: some Scene {
        //        WindowGroup {
        //            AppContainer()
        //                .environment(vm)
        //        }
        
        MenuBarExtra("Menu Bar Extra", systemImage: "memorychip") {
            HomeView()
                .environment(vm)
                .frame(width: 300)
        }
        .menuBarExtraStyle(.window)
        
        Settings {
            AppSettings()
            //                        .environment(vm)
        }
    }
}
