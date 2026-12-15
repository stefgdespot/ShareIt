import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var context
    
    var body: some View {
        NavigationStack {
            ItemListView(context: context)
        }
    }
}

#Preview {
    ContentView()
}
