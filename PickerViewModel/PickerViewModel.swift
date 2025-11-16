import SwiftUI
import Combine

@MainActor
class PickerViewModel: ObservableObject {
    @Published var exercises: [BaseExercise] = []
    @Published var resentlyViewed: [BaseExercise] = []
    @Published var filters = ExerciseFilters()
    
    init() {
       loadData()
    }
    
    private func loadData(){
        guard let url = Bundle.main.url(forResource: "data", withExtension: "json") else {
            print("PickerViewModel.loadData: data.json not found in bundle")
            self.exercises = []
            return
        }
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let items = try decoder.decode([BaseExercise].self, from: data)
            self.exercises = items
        } catch {
            print("PickerViewModel.loadData: failed to decode data.json — \(error)")
            self.exercises = []
        }
    }
    
    func addExerciseToHistory(_ exercise: BaseExercise) {
        if let index = resentlyViewed.firstIndex(of: exercise) {
            resentlyViewed.remove(at: index)
        }
        resentlyViewed.insert(exercise, at: 0)
        if resentlyViewed.count > 50 { resentlyViewed.removeLast() }
    }
    
    // MARK: - filters
    func matchesAll(_ exercise: BaseExercise) -> Bool {
        matchesType(exercise)
        && matchesDifficulty(exercise)
        && matchesMuscleGroups(exercise)
        && matchesAgonists(exercise)
        && matchesSynergists(exercise)
        && matchesAntagonists(exercise)
        && matchesEquipment(exercise)
    }
    func matchesType(_ exercise: BaseExercise) -> Bool {
        if filters.typeOfExercise.isEmpty { return true }
        let selected = filters.typeOfExercise.map(\.rawValue)
        let exerciseTypes = exercise.typeOfExercise.map(\.rawValue)
        return !Set(selected).isDisjoint(with: exerciseTypes)
    }
    
    func matchesDifficulty(_ exercise: BaseExercise) -> Bool {
        if filters.difficulty.isEmpty { return true }
        return filters.difficulty.contains(exercise.difficulty)
    }
    func exerciseMuscleGroups(_ exercise: BaseExercise) -> [MuscleGroup] {
        if !exercise.mainGroup.isEmpty {
            return exercise.mainGroup
        }
        return []
    }
    func matchesMuscleGroups(_ exercise: BaseExercise) -> Bool {
        if filters.selectedMainExerciseGroup.isEmpty { return true }
        let groups = exerciseMuscleGroups(exercise)
        if groups.isEmpty { return false }
        return groups.contains { mg in
            let discrete = Set(mg.groopToDiscrete)
            return !discrete.isDisjoint(with: filters.selectedMainExerciseGroup)
        }
    }
    func matchesAgonists(_ exercise: BaseExercise) -> Bool {
        if filters.selectedAgonistMuscles.isEmpty { return true }
        let all = exercise.exerciseVariations.flatMap { $0.agonistMuscles }
        return !filters.selectedAgonistMuscles.isDisjoint(with: all)
    }
    func matchesSynergists(_ exercise: BaseExercise) -> Bool {
        if filters.selectedSynergistMuscle.isEmpty { return true }
        let all = exercise.exerciseVariations.flatMap { $0.synergistMuscle }
        return !filters.selectedSynergistMuscle.isDisjoint(with: all)
    }
    func matchesAntagonists(_ exercise: BaseExercise) -> Bool {
        if filters.selectedAntagonistMuscles.isEmpty { return true }
        let all = exercise.exerciseVariations.flatMap { $0.antagonistMuscles }
        return !filters.selectedAntagonistMuscles.isDisjoint(with: all)
    }
    func matchesEquipment(_ exercise: BaseExercise) -> Bool {
        true
    }
    var countFilteredExercises: Int {
        exercises.filter { matchesAll($0) }.count
    }
    
    func filteredExercises(universe: [BaseExercise], searchText: String) -> [BaseExercise] {
        let base = universe.filter { exercise in
            matchesAll(exercise)
        }
        let trimmed = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty {
            return base
        } else {
            return base.filter { exercise in
                let inTitle = exercise.localizedTitle.containsIgnoringYo(trimmed)
                let inVariations = exercise.exerciseVariations.contains { $0.localizedTitle.containsIgnoringYo(trimmed) }
                return inTitle || inVariations
            }
        }
    }
    
    func activeChips() -> [Chip] {
        var chips: [Chip] = []
        chips += filters.selectedMainExerciseGroup.map { .muscleGroup($0) }
        chips += filters.selectedAgonistMuscles.map { .agonist($0) }
        chips += filters.selectedSynergistMuscle.map { .synergist($0) }
        chips += filters.selectedAntagonistMuscles.map { .antagonist($0) }
        chips += filters.difficulty.map { .difficulty($0) }
        chips += filters.typeOfExercise.map { .type($0) }
        chips += filters.equipmentType.map { .equipmentType($0) }
        if filters.equipmentNeeded { chips.append(.equipmentNeeded) }
        return chips
    }
    
    func removeFilterChip(_ chip: Chip) {
        var f = filters
        switch chip {
        case .muscleGroup(let value):
            f.selectedMainExerciseGroup.remove(value)
        case .agonist(let value):
            f.selectedAgonistMuscles.remove(value)
        case .synergist(let value):
            f.selectedSynergistMuscle.remove(value)
        case .antagonist(let value):
            f.selectedAntagonistMuscles.remove(value)
        case .difficulty(let value):
            f.difficulty.remove(value)
        case .type(let value):
            f.typeOfExercise.remove(value)
        case .equipmentType(let value):
            var set = f.equipmentType
            set.remove(value)
            f.equipmentType = set
        case .equipmentNeeded:
            f.equipmentNeeded = false
        }
        f.recalc()
        filters = f
    }
}

