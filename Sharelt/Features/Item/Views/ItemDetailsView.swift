import SwiftUI

struct ItemDetailsView: View {
    @Environment(\.dismiss) private var dismiss
    
    @State private var viewModel: ItemDetailsViewModel
    @State var item: Item
    
    init(item: Item, itemStore: ItemStore) {
        _viewModel = State(initialValue: ItemDetailsViewModel(itemStore: itemStore))
        _item = State(initialValue: item)
    }
    
    var body: some View {
        Form {
            HStack {
                Text("Titel")
                
                Spacer()
                
                TextField("Titel", text: $item.title)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.trailing)
            }
            
            Picker("Kategori", selection: $item.category) {
                ForEach(ItemCategory.allCases, id: \.self) { category in
                    Text(category.title)
                        .tag(category)
                }
            }
            
            Picker("Status", selection: $item.status) {
                ForEach(ItemStatus.allCases, id: \.self) { status in
                    Text(status.title)
                        .tag(status)
                }
            }
            
            Section("Beskrivelse") {
                TextEditor(text: $item.description)
                    .frame(minHeight: 200)
                    .foregroundStyle(.secondary)
            }
            
            Section {
                Button {
                    viewModel.editItem(item: item)
                    dismiss()
                } label: {
                    Text("Rediger")
                        .frame(maxWidth: .infinity, alignment: .center)
                        .frame(height: 50)
                        .font(.headline)
                        .background(.green, in: .capsule)
                        .foregroundStyle(.white)
                }
                
                Button("Slet genstand") {
                    viewModel.deleteItem(item: item)
                    dismiss()
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .font(.headline)
                .foregroundStyle(.red)
            }
            .listRowInsets(EdgeInsets())
            .listRowSeparator(.hidden)
            .listRowBackground(Color.clear)
        }
        .scrollDismissesKeyboard(.immediately)
        .navigationTitle("Detaljer")
        .navigationBarTitleDisplayMode(.large)
    }
}

#Preview {
    NavigationStack {
        ItemDetailsView(item: .mockItem, itemStore: ItemStore())
    }
}
