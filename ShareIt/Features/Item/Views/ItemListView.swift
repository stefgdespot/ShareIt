import SwiftUI
import SwiftData

struct ItemListView: View {
    @State private var viewModel: ItemListViewModel
    
    @Query private var items: [Item]
    
    private let context: ModelContext
    
    init(context: ModelContext) {
        _viewModel = State(initialValue: ItemListViewModel(context: context))
        self.context = context
    }
    
    var body: some View {
        List {
            if items.isEmpty {
                ContentUnavailableView(
                    "Ingen genstande",
                    systemImage: "cube",
                    description: Text("Der er ingen genstande endnu.")
                )
            } else {
                ForEach(items) { item in
                    NavigationLink(value: ItemRoute.itemDetails(item)) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text(item.title)
                                    .font(.headline)
                                
                                Text("Kategori: \(item.category.title)")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                            
                            Spacer()
                            
                            Text(item.status.title)
                                .foregroundStyle(item.status.color)
                        }
                    }
                    .foregroundStyle(.primary)
                    .swipeActions {
                        Button {
                            viewModel.deleteItem(item: item)
                        } label: {
                            Label("Slet", systemImage: "trash")
                        }
                        .tint(.red)
                    }
                }
            }
        }
        .navigationTitle("Genstande")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink(value: ItemRoute.addItem) {
                    Image(systemName: "plus")
                }
                .foregroundStyle(.primary)
            }
        }
        .alert(item: $viewModel.alert) { alert in
            switch alert {
            case .error(let message):
                Alert(title: Text("Fejl"), message: Text(message))
            }
        }
        .navigationDestination(for: ItemRoute.self) { route in
            switch route {
            case .addItem:
                AddItemView(context: context)
            case .itemDetails(let item):
                ItemDetailsView(item: item, context: context)
            }
        }
    }
}

#Preview {
    let container = try! ModelContainer(
        for: Item.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )
    
    NavigationStack {
        ItemListView(context: container.mainContext)
    }
    .modelContainer(container)
}
