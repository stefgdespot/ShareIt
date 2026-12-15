import SwiftUI
import SwiftData

struct AddItemView: View {
    @Environment(\.dismiss) private var dismiss
    
    @State private var viewModel: AddItemViewModel
    
    init(context: ModelContext) {
        _viewModel = State(initialValue: AddItemViewModel(context: context))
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
                    Text("Vælg")
                        .tag(nil as ItemCategory?)

                    ForEach(ItemCategory.allCases, id: \.self) { category in
                        Text(category.title)
                            .tag(category as ItemCategory?)
                    }
                }
                .tint(.main)
            }
            
            Section("Status") {
                Picker("Status", selection: $viewModel.status) {
                    Text("Vælg")
                        .tag(nil as ItemStatus?)
                    
                    ForEach(ItemStatus.allCases, id: \.self) { status in
                        Text(status.title)
                            .tag(status)
                    }
                }
                .tint(.main)
            }
            
            Section {
                Button {
                    viewModel.addItem()
                    dismiss()
                } label: {
                    Text("Tilføj")
                        .frame(maxWidth: .infinity, alignment: .center)
                        .frame(height: 50)
                        .font(.headline)
                        .background(.main, in: .capsule)
                        .foregroundStyle(.white)
                }
                .buttonStyle(.plain)
                .disabled(!viewModel.isFormValid)
            }
            .listRowInsets(EdgeInsets())
            .listRowSeparator(.hidden)
            .listRowBackground(Color.clear)
        }
        .scrollDismissesKeyboard(.immediately)
        .navigationTitle("Tilføj genstand")
        .navigationBarTitleDisplayMode(.large)
        .alert(item: $viewModel.alert) { alert in
            switch alert {
            case .noCategory:
                Alert(title: Text("Ingen kategori valgt"), message: Text("Du har ikke valgt nogen kategori."))
            case .noStatus:
                Alert(title: Text("Ingen status valgt"), message: Text("Du har ikke valgt nogen status."))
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
        AddItemView(context: container.mainContext)
    }
    .modelContainer(container)
}
