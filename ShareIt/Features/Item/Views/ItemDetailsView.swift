import SwiftUI

struct ItemDetailsView: View {
    @Environment(\.dismiss) private var dismiss
    
    @State private var viewModel: ItemDetailsViewModel
    @State var item: Item
    
    let originalItem: Item
    
    init(item: Item, itemStore: ItemStore) {
        _viewModel = State(initialValue: ItemDetailsViewModel(itemStore: itemStore))
        _item = State(initialValue: item)
        self.originalItem = item
    }
    
    var body: some View {
        Form {
            Section("Titel") {
                TextField("Titel", text: $item.title)
                    .tint(.main)
            }
            
            Section("Beskrivelse") {
                TextEditor(text: $item.description)
                    .frame(minHeight: 150)
                    .tint(.main)
            }
            
            Section("Kategori") {
                Picker("Kategori", selection: $item.category) {
                    ForEach(ItemCategory.allCases, id: \.self) { category in
                        Text(category.title)
                            .tag(category)
                    }
                }
                .tint(.main)
            }
            
            Section("Status") {
                Picker("Status", selection: $item.status) {
                    ForEach(ItemStatus.allCases, id: \.self) { status in
                        Text(status.title)
                            .tag(status)
                    }
                }
                .tint(.main)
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
                        .background(.main, in: .capsule)
                        .foregroundStyle(.white)
                }
                .buttonStyle(.plain)
                .disabled(originalItem == item || !viewModel.isFormValid(item: item))
                .opacity(originalItem == item || !viewModel.isFormValid(item: item) ? 0.5 : 1)
                
                Button("Slet genstand") {
                    viewModel.deleteItem(item: item)
                    dismiss()
                }
                .buttonStyle(.plain)
                .frame(maxWidth: .infinity, alignment: .center)
                .font(.headline)
                .foregroundStyle(.red)
            }
            .listRowInsets(EdgeInsets())
            .listRowSeparator(.hidden)
            .listRowBackground(Color.clear)
        }
        .scrollDismissesKeyboard(.immediately)
        .navigationTitle("Detaljer og rediger")
        .navigationBarTitleDisplayMode(.large)
    }
}

#Preview {
    NavigationStack {
        ItemDetailsView(item: .mockItem, itemStore: ItemStore())
    }
}
