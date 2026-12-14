import SwiftUI

struct ItemListView: View {
    @State private var viewModel = ItemListViewModel()
    
    var body: some View {
        List(viewModel.items) { item in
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
        .navigationTitle("Genstande")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    
                } label: {
                    Image(systemName: "plus")
                }
                .foregroundStyle(.primary)
            }
        }
    }
}

#Preview {
    NavigationStack {
        ItemListView()
    }
}
