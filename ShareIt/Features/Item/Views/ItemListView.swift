import SwiftUI

struct ItemListView: View {
    @State private var itemStore: ItemStore
    @State private var viewModel: ItemListViewModel
    
    init() {
        let itemStore = ItemStore()
        
        _itemStore = State(initialValue: itemStore)
        _viewModel = State(initialValue: ItemListViewModel(itemStore: itemStore))
    }
    
    var body: some View {
        List {
            if itemStore.items.isEmpty {
                ContentUnavailableView(
                    "Ingen genstande",
                    systemImage: "cube",
                    description: Text("Der er ingen genstande endnu.")
                )
            } else {
                ForEach(itemStore.items) { item in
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
                }
                .onDelete { indexSet in
                    viewModel.deleteItem(indexSet: indexSet)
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
        .navigationDestination(for: ItemRoute.self) { route in
            switch route {
            case .addItem:
                AddItemView(itemStore: itemStore)
            case .itemDetails(let item):
                ItemDetailsView(item: item, itemStore: itemStore)
            }
        }
    }
}

#Preview {
    NavigationStack {
        ItemListView()
    }
}
