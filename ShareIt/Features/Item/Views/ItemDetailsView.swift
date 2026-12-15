import SwiftUI
import SwiftData

struct ItemDetailsView: View {
    @Environment(\.dismiss) private var dismiss
    
    @State private var viewModel: ItemDetailsViewModel
    
    init(item: Item, context: ModelContext) {
        _viewModel = State(initialValue: ItemDetailsViewModel(context: context, item: item))
    }
    
    var body: some View {
        Form {
            Section("Titel") {
                TextField("Titel", text: $viewModel.title)
                    .tint(.main)
            }
            
            Section("Beskrivelse") {
                TextEditor(text: $viewModel.details)
                    .frame(minHeight: 150)
                    .tint(.main)
            }
            
            Section("Kategori") {
                Picker("Kategori", selection: $viewModel.category) {
                    ForEach(ItemCategory.allCases, id: \.self) { category in
                        Text(category.title)
                            .tag(category)
                    }
                }
                .tint(.main)
            }
            
            Section("Status") {
                Picker("Status", selection: $viewModel.status) {
                    ForEach(ItemStatus.allCases, id: \.self) { status in
                        Text(status.title)
                            .tag(status)
                    }
                }
                .tint(.main)
            }
            
            Section {
                Button {
                    viewModel.editItem()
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
                .disabled(!viewModel.isFormValid)
                .opacity(!viewModel.isFormValid ? 0.5 : 1)
                
                Button("Slet genstand") {
                    viewModel.alert = .deleteConfirmation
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
        .alert(item: $viewModel.alert) { alert in
            switch alert {
            case .deleteConfirmation:
                Alert(
                    title: Text("Slet genstand?"),
                    message: Text("Er du sikker på at du vil slette denne genstand?"),
                    primaryButton: .destructive(Text("Slet")) {
                        viewModel.deleteItem()
                        dismiss()
                    },
                    secondaryButton: .cancel(Text("Annuller"))
                )
            case .error(let message):
                Alert(title: Text("Fejl"), message: Text(message))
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
        ItemDetailsView(item: .mockItem, context: container.mainContext)
    }
    .modelContainer(container)
}
