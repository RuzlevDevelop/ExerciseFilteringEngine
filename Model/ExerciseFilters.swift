//
//  ExerciseFilters.swift
//  Body Manager
//
//  Created by Сергей Рузлев on 11/11/2025.
//

import SwiftUI

// MARK: - ExerciseFilters (struct)
struct ExerciseFilters {
    // MARK: Selections
    var selectedMainExerciseGroup: Set<DiscreteMuscleGroup> = []
    var selectedAgonistMuscles: Set<Muscles> = []
    var selectedSynergistMuscle: Set<Muscles> = []
    var selectedAntagonistMuscles: Set<Muscles> = []
    
    // MARK: Filtered sources
    var filteredMainExerciseGroup: Set<DiscreteMuscleGroup> = Set(DiscreteMuscleGroup.allCases)
    var filteredAgonistMuscles: Set<Muscles> = Set(Muscles.allCases)
    var filteredSynergistMuscle: Set<Muscles> = Set(Muscles.allCases)
    var filteredAntagonistMuscles: Set<Muscles> = Set(Muscles.allCases)

    // MARK: Other filters
    var typeOfExercise: Set<ExerciseType> = []
    var difficulty: Set<ExerciseDifficulty> = []
    private var _equipmentType: Set<EquipmentType> = []

    // MARK: Equipment binding-like API
    var equipmentType: Set<EquipmentType> {
        get { _equipmentType }
        set {
            _equipmentType = newValue
            equipmentNeeded = _equipmentType.contains(.selfBody)
        }
    }

    var equipmentNeeded: Bool = false {
        didSet {
            if equipmentNeeded {
                _equipmentType.insert(.selfBody)
            } else {
                _equipmentType.remove(.selfBody)
            }
        }
    }

    
    // MARK: Public mutation helpers to keep consistency
    // Вызывайте после изменения значимых свойств, если меняете их пачкой
    mutating func recalc() {
        enforceSelectionExclusivity()
        updateFilteredMuscles()
    }
    
    // MARK: Relations helpers
    private func relationsWhereAgonist(_ m: Muscles) -> [MuscleRelations] {
        muscleRelations.filter { $0.agonists == m }
    }
    private func relationsWhereSynergist(_ m: Muscles) -> [MuscleRelations] {
        muscleRelations.filter { $0.synergists.contains(m) }
    }
    private func relationsWhereAntagonist(_ m: Muscles) -> [MuscleRelations] {
        muscleRelations.filter { $0.antagonists.contains(m) }
    }
    
    func getMuscleRelations(for muscle: Muscles) -> (
        agonists: [Muscles],
        synergists: [Muscles],
        antagonists: [Muscles],
        groups: [DiscreteMuscleGroup]
    ) {
        let asAgonist = relationsWhereAgonist(muscle)
        let asSynergist = relationsWhereSynergist(muscle)
        let asAntagonist = relationsWhereAntagonist(muscle)

        let synergists = Array(Set(asAgonist.flatMap { $0.synergists }))
        let antagonists = Array(Set(asAgonist.flatMap { $0.antagonists }))
        let agonists = Array(Set(asSynergist.map { $0.agonists } + asAntagonist.map { $0.agonists }))
        let groups: [DiscreteMuscleGroup] = Array(Set((asAgonist + asSynergist + asAntagonist).flatMap { $0.mainGroup }))

        return (agonists, synergists, antagonists, groups)
    }
    
    // MARK: Filtering logic
    private mutating func updateFilteredMuscles() {
        var allowedGroups = Set(DiscreteMuscleGroup.allCases)
        var allowedAgonists = Set(Muscles.allCases)
        var allowedSynergists = Set(Muscles.allCases)
        var allowedAntagonists = Set(Muscles.allCases)
        
        if !selectedMainExerciseGroup.isEmpty {
            let musclesFromSelectedGroups = Set(
                muscleRelations
                    .filter { !Set($0.mainGroup).isDisjoint(with: selectedMainExerciseGroup) }
                    .flatMap { relation in
                        [relation.agonists] + relation.synergists + relation.antagonists
                    }
            )
            allowedAgonists.formIntersection(musclesFromSelectedGroups)
            allowedSynergists.formIntersection(musclesFromSelectedGroups)
            allowedAntagonists.formIntersection(musclesFromSelectedGroups)
        }
        
        if !selectedAgonistMuscles.isEmpty {
            let rels = selectedAgonistMuscles.flatMap { relationsWhereAgonist($0) }
            let relatedSynergists = Set(rels.flatMap { $0.synergists })
            let relatedAntagonists = Set(rels.flatMap { $0.antagonists })
            let groupsFromAgonists = Set(rels.flatMap { $0.mainGroup })
            
            allowedSynergists.formIntersection(relatedSynergists)
            allowedAntagonists.formIntersection(relatedAntagonists)
            allowedGroups.formIntersection(groupsFromAgonists)
        }
        
        if !selectedSynergistMuscle.isEmpty {
            let rels = selectedSynergistMuscle.flatMap { relationsWhereSynergist($0) }
            let relatedAgonists = Set(rels.map { $0.agonists })
            let groupsFromSynergists = Set(rels.flatMap { $0.mainGroup })
            
            allowedAgonists.formIntersection(relatedAgonists)
            allowedGroups.formIntersection(groupsFromSynergists)
        }
        
        if !selectedAntagonistMuscles.isEmpty {
            let rels = selectedAntagonistMuscles.flatMap { relationsWhereAntagonist($0) }
            let relatedAgonists = Set(rels.map { $0.agonists })
            let groupsFromAntagonists = Set(rels.flatMap { $0.mainGroup })
            
            allowedAgonists.formIntersection(relatedAgonists)
            allowedGroups.formIntersection(groupsFromAntagonists)
        }
        
        allowedAgonists.subtract(selectedSynergistMuscle)
        allowedAgonists.subtract(selectedAntagonistMuscles)
        
        allowedSynergists.subtract(selectedAgonistMuscles)
        allowedSynergists.subtract(selectedAntagonistMuscles)
        
        allowedAntagonists.subtract(selectedAgonistMuscles)
        allowedAntagonists.subtract(selectedSynergistMuscle)
        
        allowedAgonists.formUnion(selectedAgonistMuscles)
        allowedSynergists.formUnion(selectedSynergistMuscle)
        allowedAntagonists.formUnion(selectedAntagonistMuscles)
        allowedGroups.formUnion(selectedMainExerciseGroup)
        
        filteredMainExerciseGroup = allowedGroups
        filteredAgonistMuscles = allowedAgonists
        filteredSynergistMuscle = allowedSynergists
        filteredAntagonistMuscles = allowedAntagonists
    }

    // MARK: Exclusivity
    private mutating func enforceSelectionExclusivity() {
        let agonists = selectedAgonistMuscles
        let synergists = selectedSynergistMuscle
        let antagonists = selectedAntagonistMuscles

        selectedSynergistMuscle.subtract(agonists)
        selectedAntagonistMuscles.subtract(agonists)

        selectedAgonistMuscles.subtract(synergists)
        selectedAntagonistMuscles.subtract(synergists)

        selectedAgonistMuscles.subtract(antagonists)
        selectedSynergistMuscle.subtract(antagonists)
    }
}

