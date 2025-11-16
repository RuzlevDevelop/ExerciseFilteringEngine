//
//  ExercisePickerTests.swift
//  ExercisePickerTests
//
//  Created by Сергей Рузлев on 16/11/2025.
//

import Testing
@testable import ExercisePicker // твой app module

struct ExerciseFiltersDomainTests {
    
    // MARK: отноение мыщц
    
    @Test func test_selectingGroupNarrowsMuscles() {
        var filters = ExerciseFilters()
        
        filters.selectedMainExerciseGroup = [.chest]
        filters.recalc()
        
        let expected = Set(
            muscleRelations
                .filter { !Set($0.mainGroup).isDisjoint(with: [.chest]) }
                .flatMap { [$0.agonists] + $0.synergists + $0.antagonists }
        )
        
        #expect(filters.filteredAgonistMuscles == expected)
        #expect(filters.filteredSynergistMuscle == expected)
        #expect(filters.filteredAntagonistMuscles == expected)
    }

    // MARK: фильтр мышц по агонисту
    
    @Test func test_agonistSelectionNarrowsGroups() {
        var filters = ExerciseFilters()
        
        filters.selectedAgonistMuscles = [.bicepsBrachii]
        filters.recalc()
        
        let relatedGroups = Set(
            muscleRelations
                .filter { $0.agonists == .bicepsBrachii }
                .flatMap { $0.mainGroup }
        )
        
        #expect(filters.filteredMainExerciseGroup == relatedGroups)
    }
    
    // MARK: отскаем лишние мыщцы
    @Test func test_combinedFilteringDoesNotAllowIllegalMuscles() {
        var filters = ExerciseFilters()
        
        filters.selectedMainExerciseGroup = [.chest]
        filters.selectedAgonistMuscles = [.pectoralisMajor]
        filters.recalc()
        
        // закон логики спортзала №52: когда качается грудь, ягодичные мыщцы ей не мешают :)
        #expect(filters.filteredAgonistMuscles.contains(.gluteusMaximus) == false)
    }
}
