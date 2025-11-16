import SwiftUI

struct FilterView: View {
    @EnvironmentObject var viewModel: PickerViewModel
    let onExerciseSelected: (ExerciseWithParameters) -> Void

    private var countFilteredExercises: Int {
        viewModel.countFilteredExercises
    }

    var body: some View {
        Form {
            Section("Мышцы") {
                NavigationLink(
                    destination: {
                        EnumMultiPicker(
                            title: "Группа мышц",
                            items: Array(viewModel.filters.filteredMainExerciseGroup),
                            selection: Binding(
                                get: { viewModel.filters.selectedMainExerciseGroup },
                                set: { newSelection in
                                    var f = viewModel.filters
                                    f.selectedMainExerciseGroup = newSelection
                                    f.recalc()
                                    viewModel.filters = f
                                }
                            )
                        ) { newSelection in
                            var f = viewModel.filters
                            f.selectedMainExerciseGroup = newSelection
                            f.recalc()
                            viewModel.filters = f
                        }
                    },
                    label: {
                        Text("Группа мышц: \(viewModel.filters.selectedMainExerciseGroup.map { $0.localizedTitle() }.joined(separator: ", "))")
                    }
                )
                
                NavigationLink(
                    destination: {
                        EnumMultiPicker(
                            title: "Агонисты",
                            items: Array(viewModel.filters.filteredAgonistMuscles),
                            selection: Binding(
                                get: { viewModel.filters.selectedAgonistMuscles },
                                set: { newSelection in
                                    var f = viewModel.filters
                                    f.selectedAgonistMuscles = newSelection
                                    f.recalc()
                                    viewModel.filters = f
                                }
                            )
                        ) { newSelection in
                            var f = viewModel.filters
                            f.selectedAgonistMuscles = newSelection
                            f.recalc()
                            viewModel.filters = f
                        }
                    },
                    label: {
                        Text("Агонисты: \(viewModel.filters.selectedAgonistMuscles.map { $0.localizedTitle() }.joined(separator: ", "))")
                    }
                )
                
                NavigationLink(
                    destination: {
                        EnumMultiPicker(
                            title: "Синергисты",
                            items: Array(viewModel.filters.filteredSynergistMuscle),
                            selection: Binding(
                                get: { viewModel.filters.selectedSynergistMuscle },
                                set: { newSelection in
                                    var f = viewModel.filters
                                    f.selectedSynergistMuscle = newSelection
                                    f.recalc()
                                    viewModel.filters = f
                                }
                            )
                        ) { newSelection in
                            var f = viewModel.filters
                            f.selectedSynergistMuscle = newSelection
                            f.recalc()
                            viewModel.filters = f
                        }
                    },
                    label: {
                        Text("Синергисты: \(viewModel.filters.selectedSynergistMuscle.map { $0.localizedTitle() }.joined(separator: ", "))")
                    }
                )
                
                NavigationLink(
                    destination:{
                        EnumMultiPicker(
                            title: "Антагонисты",
                            items: Array(viewModel.filters.filteredAntagonistMuscles),
                            selection: Binding(
                                get: { viewModel.filters.selectedAntagonistMuscles },
                                set: { newSelection in
                                    var f = viewModel.filters
                                    f.selectedAntagonistMuscles = newSelection
                                    f.recalc()
                                    viewModel.filters = f
                                }
                            )
                        ) { newSelection in
                            var f = viewModel.filters
                            f.selectedAntagonistMuscles = newSelection
                            f.recalc()
                            viewModel.filters = f
                        }
                    },
                    label: {
                        Text("Антагонисты: \(viewModel.filters.selectedAntagonistMuscles.map { $0.localizedTitle() }.joined(separator: ", "))")
                    }
                )
            }
            
            Section("Параметры") {
                NavigationLink("Сложность: \(viewModel.filters.difficulty.map { $0.localizedTitle() }.joined(separator: ", "))") {
                    EnumMultiPicker(
                        title: "Сложность",
                        items: ExerciseDifficulty.allCases,
                        selection: Binding(
                            get: { viewModel.filters.difficulty },
                            set: { newSelection in
                                var f = viewModel.filters
                                f.difficulty = newSelection
                                f.recalc()
                                viewModel.filters = f
                            }
                        )
                    ) { newSelection in
                        var f = viewModel.filters
                        f.difficulty = newSelection
                        f.recalc()
                        viewModel.filters = f
                    }
                }
                Toggle("Без оборудования", isOn: Binding(
                    get: { viewModel.filters.equipmentNeeded },
                    set: { newValue in
                        var f = viewModel.filters
                        f.equipmentNeeded = newValue
                        f.recalc()
                        viewModel.filters = f
                    }
                ))
            }
            
            Section("Оборудование") {
                NavigationLink("Тип оборудования: \(viewModel.filters.equipmentType.map { $0.localizedTitle() }.joined(separator: ", "))") {
                    EnumMultiPicker(
                        title: "Тип оборудования",
                        items: EquipmentType.allCases,
                        selection: Binding(
                            get: { viewModel.filters.equipmentType },
                            set: { newSelection in
                                var f = viewModel.filters
                                f.equipmentType = newSelection
                                f.recalc()
                                viewModel.filters = f
                            }
                        )
                    ) { newSelection in
                        var f = viewModel.filters
                        f.equipmentType = newSelection
                        f.recalc()
                        viewModel.filters = f
                    }
                }
            }
        }
    }
}

