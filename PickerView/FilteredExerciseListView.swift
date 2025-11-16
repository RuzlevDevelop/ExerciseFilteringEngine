import SwiftUI

struct FilteredExerciseListView: View {
    @EnvironmentObject var viewModel: PickerViewModel
    @Environment(\.dismiss) var dismiss
    
    let onExerciseSelected: (ExerciseWithParameters) -> Void
    let mappingType: MappingType
    var initialExercises: [BaseExercise]? = nil
    
    @State private var filteredExrcises: [BaseExercise] = []
    @State private var searchText: String = ""

    enum MappingType: String, Identifiable {
        case disclosured, oneLine
        var id: String { rawValue }
    }


    private struct Grouped: Identifiable, Hashable {
        let id: String
        let group: MuscleGroup
        let items: [BaseExercise]
    }

    private var groupedExercises: [Grouped] {
        let groupsDict: [MuscleGroup: [BaseExercise]] = Dictionary(grouping: filteredExrcises) { ex in
            let groups = viewModel.exerciseMuscleGroups(ex)
            return groups.first ?? .fullBody
        }

        let sortedKeys = groupsDict.keys.sorted {
            $0.localizedTitle().localizedCaseInsensitiveCompare($1.localizedTitle()) == .orderedAscending
        }

        return sortedKeys.map { key in
            Grouped(id: key.rawValue, group: key, items: groupsDict[key] ?? [])
        }
    }

    var body: some View {
        NavigationStack {
            List {
                if !viewModel.activeChips().isEmpty {
                    Section {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                ForEach(viewModel.activeChips(), id: \.self) { chip in
                                    HStack(spacing: 6) {
                                        Text(chip.title).font(.caption)
                                        Image(systemName: "xmark.circle.fill").font(.caption)
                                    }
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 6)
                                    .background(.thinMaterial, in: Capsule())
                                    .onTapGesture { viewModel.removeFilterChip(chip) }
                                }
                            }
                            .padding(.vertical, 4)
                            .padding(.horizontal)
                        }
                    }
                }

                switch mappingType {
                case .disclosured:
                    ForEach(groupedExercises) { group in
                        Section(header: Text(group.group.localizedTitle())) {
                            ForEach(group.items) { exercise in
                                DisclosureGroup {
                                    ExerciseVariationRow(baseExercise: exercise, onExerciseSelected: { variation in
                                        var target = exercise
                                        target.exerciseVariations = [variation]
                                        let withParams = ExerciseWithParameters(exercise: target, parameters: Parameters())
                                        onExerciseSelected(withParams)
                                        viewModel.addExerciseToHistory(target)
                                    })
                                    .environmentObject(viewModel)
                                } label: {
                                    Text(exercise.localizedTitle)
                                }
                            }
                        }
                    }
                case .oneLine:
                    ForEach(filteredExrcises) { exercise in
                        Section(header: Text(viewModel.exerciseMuscleGroups(exercise).first?.localizedTitle() ?? "")) {
                            ForEach(exercise.exerciseVariations) { variation in
                                Button {
                                    var target = exercise
                                    target.exerciseVariations = [variation]
                                    let withParams = ExerciseWithParameters(exercise: target, parameters: Parameters())
                                    onExerciseSelected(withParams)
                                } label: {
                                    Text("\(exercise.localizedTitle) — \(variation.localizedTitle)")
                                        .lineLimit(1)
                                        .truncationMode(.middle)
                                }
                            }
                        }
                    }
                }
            }
            .listStyle(.insetGrouped)
            .overlay {
                if filteredExrcises.isEmpty {
                    ContentUnavailableView(
                        "Ничего не найдено",
                        systemImage: "magnifyingglass",
                        description: Text("Измени параметры фильтра, чтобы увидеть упражнения")
                    )
                }
            }
            .navigationTitle("Упражнения")
            .navigationBarTitleDisplayMode(.inline)
            .modifier(ConditionalSearchable(isEnabled: mappingType == .disclosured, text: $searchText))
            .disableAutocorrection(true)
            .textInputAutocapitalization(.never)
            .onChange(of: searchText) { _, _ in
                applyFilters()
            }
            .onChange(of: viewModel.filters.typeOfExercise) { _, _ in
                applyFilters()
            }
            .onChange(of: viewModel.filters.difficulty) { _, _ in
                applyFilters()
            }
            .onChange(of: viewModel.filters.selectedMainExerciseGroup) { _, _ in
                applyFilters()
            }
            .onChange(of: viewModel.filters.selectedAgonistMuscles) { _, _ in
                applyFilters()
            }
            .onChange(of: viewModel.filters.selectedSynergistMuscle) { _, _ in
                applyFilters()
            }
            .onChange(of: viewModel.filters.selectedAntagonistMuscles) { _, _ in
                applyFilters()
            }
            .onChange(of: viewModel.filters.equipmentType) { _, _ in
                applyFilters()
            }
            .onChange(of: viewModel.filters.equipmentNeeded) { _, _ in
                applyFilters()
            }
            .onAppear {
                applyFilters()
            }
        }
    }

    private func applyFilters() {
        let universe: [BaseExercise] = initialExercises ?? viewModel.exercises
        let base = universe.filter { ex in
            viewModel.matchesAll(ex)
        }
        let trimmed = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty {
            filteredExrcises = base
        } else {
            filteredExrcises = base.filter { ex in
                let inTitle = ex.localizedTitle.containsIgnoringYo(trimmed)
                let inVariations = ex.exerciseVariations.contains(where: { $0.localizedTitle.containsIgnoringYo(trimmed) })
                return inTitle || inVariations
            }
        }
    }
    
    private struct ExerciseVariationRow: View {
        let baseExercise: BaseExercise
        @State private var selectedVarioationIndex: Int?
        let onExerciseSelected: (ExerciseVariations) -> Void
        
        @State private var showInfoSheet: Bool = false
        @EnvironmentObject var viewModel: PickerViewModel
        
        var body: some View {
            VStack(alignment: .leading, spacing: 8) {
                ForEach(Array(baseExercise.exerciseVariations.enumerated()), id: \.element.id) { index, variation in
                    HStack(alignment: .center, spacing: 12) {
                        Text(variation.localizedTitle)
                            .font(.body)
                            .foregroundStyle(.primary)
                            .lineLimit(2)
                            .multilineTextAlignment(.leading)

                        Spacer()

                        Button {
                            selectedVarioationIndex = index
                            showInfoSheet = true
                        } label: {
                            Image(systemName: "info.circle")
                                .font(.title3)
                                .foregroundStyle(.secondary)
                        }
                        .buttonStyle(.plain)
                    }
                    .contentShape(Rectangle())
                    .onTapGesture { onExerciseSelected(variation) }
                    .padding(.vertical, 6)
                }
            }
            .padding(.vertical, 4)
            .sheet(isPresented: $showInfoSheet) {
                if let selectedVarioationIndex {
                    ExerciseInfoView(baseExercise: baseExercise, variationIndex: selectedVarioationIndex, viewModel: viewModel)
                }
            }
        }
    }
}
