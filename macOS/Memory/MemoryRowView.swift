import ScrechKit

struct MemoryRowView: View {
    private let name: LocalizedStringKey
    private let value: String
    private let color: Color?
    
    init(_ name: LocalizedStringKey, value: String, color: Color? = nil) {
        self.name = name
        self.value = value
        self.color = color
    }
    
    var body: some View {
        HStack {
            if let color {
                Circle()
                    .fill(color)
                    .frame(width: 8, height: 8)
                    .accessibilityHidden(true)
            }
            
            Text(name)
                .secondary()
            
            Spacer()
            
            Text(value)
                .monospacedDigit()
        }
        .accessibilityElement(children: .combine)
    }
}
