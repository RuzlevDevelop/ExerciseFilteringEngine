//
//  ExerciseInfoView.swift
//  Body Manager
//
//  Created by Сергей Рузлев on 11/11/2025.
//
import SwiftUI

struct ExerciseInfoView: View {
    let baseExercise: BaseExercise
    let variationIndex: Int
    let viewModel: PickerViewModel
    
    private var variation: ExerciseVariations {
        baseExercise.exerciseVariations[variationIndex]
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(baseExercise.localizedTitle)
                            .font(.title3.weight(.semibold))
                        Text(variation.localizedTitle)
                            .font(.headline)
                            .foregroundStyle(.secondary)
                    }
                    
                    if !variation.localizedDescription.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Описание")
                                .font(.headline)
                            Text(variation.localizedDescription)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Характеристики")
                            .font(.headline)
                        HStack(spacing: 8) {
                            metaBadge(text: baseExercise.difficulty.localizedTitle(), systemImage: "speedometer", tint: .orange)
                            metaBadge(text: baseExercise.typeOfExercise.map{$0.localizedTitle()}.joined(separator: ", "), systemImage: "square.grid.3x3.fill", tint: .blue)
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Мышечные группы")
                            .font(.headline)
                        Text(baseExercise.mainGroup.map{$0.localizedTitle()}.joined(separator: ", "))
                            .font(.subheadline)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Оборудование")
                            .font(.headline)
                        Text(variation.equipment.map{$0.localizedTitle()}.joined(separator: ", "))
                            .font(.subheadline)
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Мышцы")
                            .font(.headline)
                        
                        if !variation.agonistMuscles.isEmpty {
                            HStack{
                                Text("Агонисты").font(.headline)
                                Text(variation.agonistMuscles.map{$0.localizedTitle()}.joined(separator: ", "))
                                    .font(.subheadline)
                            }
                            HStack{
                                Text("Синергисты").font(.headline)
                                Text(variation.synergistMuscle.map{$0.localizedTitle()}.joined(separator: ", "))
                                    .font(.subheadline)
                            }
                            HStack{
                                Text("Антагонисты").font(.headline)
                                Text(variation.antagonistMuscles.map{$0.localizedTitle()}.joined(separator: ", "))
                                    .font(.subheadline)
                            }
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Особенности")
                            .font(.headline)
                        HStack(spacing: 8) {
                            if variation.isTrainerOnly {
                                tag(text: "Только с тренером", tint: .orange)
                            }
                            if variation.isUnilateral {
                                tag(text: "Одностороннее", tint: .indigo)
                            }
                            if !variation.isTrainerOnly && !variation.isUnilateral {
                                Text("—").foregroundStyle(.secondary)
                            }
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Энергозатраты")
                            .font(.headline)
                        VStack(alignment: .leading, spacing: 6) {
                            HStack(alignment: .firstTextBaseline, spacing: 6) {
                                Image(systemName: "flame.fill").foregroundStyle(.orange)
                                Text("Базовый MET: \(String(format: "%.1f", variation.baseMet))")
                            }
                            Text("Учёт доли веса тела: \(Int(variation.bodyWeightPercentage))%")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Видео")
                            .font(.headline)
                        if let urlString = variation.videoURL, let url = URL(string: urlString), !urlString.isEmpty {
                            Link(destination: url) {
                                Label(urlString, systemImage: "play.rectangle")
                                    .lineLimit(1)
                                    .truncationMode(.middle)
                            }
                        } else {
                            Text("нет видео").foregroundStyle(.secondary)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Инфо")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    @ViewBuilder
    private func metaBadge(text: String, systemImage: String, tint: Color) -> some View {
        Label {
            Text(text).font(.caption)
        } icon: {
            Image(systemName: systemImage).font(.caption)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(tint.opacity(0.15), in: Capsule())
        .foregroundStyle(tint)
    }
    
    @ViewBuilder
    private func tag(text: String, tint: Color) -> some View {
        Text(text)
            .font(.caption2.weight(.semibold))
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(tint.opacity(0.15), in: Capsule())
            .foregroundStyle(tint)
    }
}
