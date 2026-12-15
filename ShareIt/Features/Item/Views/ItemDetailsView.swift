import SwiftUI
import SwiftData

struct ItemDetailsView: View {
    @Environment(\.dismiss) private var dismiss
    
    @State private var viewModel: ItemDetailsViewModel
    @State var item: Item
    
    @State private var showDeleteAlert = false
    
    init(item: Item, context: ModelContext) {
        _viewModel = State(initialValue: ItemDetailsViewModel(context: context))
        _item = State(initialValue: item)
    }
    
    var body: some View {
        Form {
            Section("Titel") {
                TextField("Titel", text: $item.title)
                    .tint(.main)
            }
            
            Section("Beskrivelse") {
                TextEditor(text: $item.details)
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
                .disabled(!viewModel.isFormValid(item: item))
                .opacity(!viewModel.isFormValid(item: item) ? 0.5 : 1)
                
                Button("Slet genstand") {
                    showDeleteAlert = true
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
        .alert("Slet genstand?", isPresented: $showDeleteAlert) {
            Button("Annuller", role: .cancel) {}
            Button("Slet", role: .destructive) {
                viewModel.deleteItem(item: item)
                dismiss()
            }
        } message: {
            Text("Er du sikker på at du vil slette denne genstand?")
        }
    }
}

#Preview {
    let container = try! ModelContainer(
        for: Item.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )
    
    NavigationStack {
        ItemDetailsView(item: .mockItem, context: container.mainContext)
    }
    .modelContainer(container)
}
