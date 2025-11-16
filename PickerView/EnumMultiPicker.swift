
import SwiftUI

struct EnumMultiPicker<T: CaseIterable & Hashable & Identifiable & LocalizedTitle>: View {
    @Environment(\.dismiss) var dismiss
    
    let title: String
    let items: [T]
    @Binding var selection: Set<T>
    let onSave: (Set<T>) -> Void
    
    @State private var searchText: String = ""

    var body: some View {
        let filtered = items.filter { searchText.isEmpty ? true : $0.localizedTitle().containsIgnoringYo(searchText) }
        let selectedItems = filtered.filter { selection.contains($0) }
        let unselectedItems = filtered.filter { !selection.contains($0) }

        return List {
            let sortedSelected = selectedItems.sorted { $0.localizedTitle().localizedCaseInsensitiveCompare($1.localizedTitle()) == .orderedAscending }
            let sortedUnselected = unselectedItems.sorted { $0.localizedTitle().localizedCaseInsensitiveCompare($1.localizedTitle()) == .orderedAscending }

            Section("Выбрано") {
                if sortedSelected.isEmpty {
                    EmptyView()
                } else {
                    ForEach(sortedSelected) { item in
                        row(for: item)
                    }
                }
            }

            Section("Остальные") {
                ForEach(sortedUnselected) { item in
                    row(for: item)
                }
            }
        }
        .searchable(text: $searchText)
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    selection = []
                } label: {
                    Label("Сбросить", systemImage: "arrow.trianglehead.2.clockwise.rotate.90.circle.fill")
                }
                .accessibilityLabel("Сбросить выбор")
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    onSave(selection)
                    dismiss()
                } label: {
                    Text("Готово")
                }
            }
        }
    }

    @ViewBuilder
    private func row(for item: T) -> some View {
        Button {
            toggle(item)
        } label: {
            HStack {
                Text(item.localizedTitle())
                Spacer()
                if selection.contains(item) {
                    Image(systemName: "checkmark")
                        .foregroundStyle(.black)
                        .transition(.opacity)
                        .animation(.default, value: selection.contains(item))
                }
            }
        }
    }

    private func toggle(_ item: T) {
        var new = selection
        if new.contains(item) {
            new.remove(item)
        } else {
            new.insert(item)
        }
        selection = new
    }
}
