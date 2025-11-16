import SwiftUI

struct ExercisePickerView: View {
    // MARK: Environment
    @EnvironmentObject var viewModel: PickerViewModel
    @Environment(\.dismiss) var dismiss
    
    // MARK: State
    let onExerciseSelected: (ExerciseWithParameters) -> Void
    @State private var selectedTab: FilterTab = .exerciseType
    @State private var showResults: Bool = false
    
    // MARK: Tabs enum
    enum FilterTab: CaseIterable, Identifiable {
        case exerciseType
        case history
        case filter
        
        var id: String { self.icon }
        var icon: String {
            switch self {
            case .exerciseType: return "square.grid.3x3.fill"
            case .history: return "clock.arrow.circlepath"
            case .filter: return "line.3.horizontal.decrease.circle"
            }
        }
    }
    
    // MARK: Body
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                // MARK: Mode picker
                VStack(alignment: .leading, spacing: 8) {
                    Text("Режим выбора")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .padding(.horizontal)
                    Picker("Режим выбора", selection: $selectedTab) {
                        ForEach(FilterTab.allCases) { tab in
                            Image(systemName: tab.icon)
                                .tag(tab)
                                .accessibilityLabel(Text(String(localized: {
                                    switch tab {
                                    case .exerciseType: return "По типу упражнения"
                                    case .history: return "История"
                                    case .filter: return "Фильтр"
                                    }
                                }())))
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)
                }
                .padding(.top, 12)

                // MARK: Tabs content
                Group {
                    switch selectedTab {
                    case .exerciseType:
                        ExerciseTypeView(onExerciseSelected: { onExerciseSelected($0) })
                            .environmentObject(viewModel)
                            .frame(maxWidth: .infinity)
                    case .history:
                        HistoryView(onExerciseSelected: { onExerciseSelected($0) })
                            .environmentObject(viewModel)
                            .frame(maxWidth: .infinity)
                    case .filter:
                        FilterView(onExerciseSelected: { onExerciseSelected($0) })
                            .environmentObject(viewModel)
                            .frame(maxWidth: .infinity)
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .topLeading)
            .navigationTitle("Выбор упражнения")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(role: .cancel) { dismiss() } label: { Text("Отмена") }
                        .accessibilityLabel("Закрыть выбор упражнений")
                }
            }
            .safeAreaInset(edge: .bottom) {
                Button {
                    showResults = true
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "list.bullet.rectangle")
                        Text("Показать упражнения (\(viewModel.countFilteredExercises))")
                            .font(.headline)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(Capsule().fill(Color.gray))
                    .foregroundColor(.white)
                    .padding(.horizontal)
                    .shadow(color: Color.black.opacity(0.15), radius: 6, x: 0, y: 3)
                }
                .buttonStyle(.plain)
                .padding(.top, 6)

            }
            .sheet(isPresented: $showResults) {
                NavigationStack {
                    FilteredExerciseListView(
                        onExerciseSelected: { onExerciseSelected($0) },
                        mappingType: .disclosured
                    )
                    .environmentObject(viewModel)
                    .navigationTitle("Упражнения")
                    .navigationBarTitleDisplayMode(.inline)
                }
                .presentationDetents([.large])
            }
        }
    }
}




struct ConditionalSearchable: ViewModifier {
    let isEnabled: Bool
    @Binding var text: String

    func body(content: Content) -> some View {
        if isEnabled {
            content.searchable(
                text: $text,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Поиск упражнений"
            )
        } else {
            content
        }
    }
}
