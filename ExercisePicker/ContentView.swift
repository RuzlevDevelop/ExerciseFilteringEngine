import SwiftUI

struct ContentView: View {
    @State private var showExercisePicker: Bool = false
    @State private var selectedExercise: ExerciseWithParameters?
    @StateObject private var viewModel = PickerViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                headerSection
                selectionCard
                    .animation(.smooth(duration: 0.25), value: selectedExercise?.exercise.id)
                
                Spacer()
                
                if selectedExercise != nil {
                    primaryActions
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
            .padding()
            .navigationTitle("Тренировка")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showExercisePicker = true
                    } label: {
                        Label("Выбрать", systemImage: "plus.circle.fill")
                    }
                }
            }
            .sheet(isPresented: $showExercisePicker, content: {
                ExercisePickerView(onExerciseSelected: { selection in
                    self.selectedExercise = selection
                    self.showExercisePicker = false
                })
                .environmentObject(viewModel)
            })
        }
    }
    
    // MARK: - Subviews
    
    private var headerSection: some View {
        VStack(spacing: 6) {
            Text("Выберите упражнение")
                .font(.title2.weight(.semibold))
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(.primary)
            
            Text("Откройте каталог, чтобы найти подходящее упражнение по типу, мышечной группе или истории.")
                .font(.callout)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
    
    private var selectionCard: some View {
        Button {
            showExercisePicker = true
        } label: {
            HStack(alignment: .center, spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(LinearGradient(colors: [.blue.opacity(0.25), .blue.opacity(0.1)], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(width: 56, height: 56)
                        .overlay {
                            Image(systemName: selectedExercise == nil ? "figure.strengthtraining.traditional" : "checkmark.seal.fill")
                                .font(.system(size: 24, weight: .semibold))
                                .foregroundStyle(selectedExercise == nil ? .blue : .green)
                        }
                }
                
                VStack(alignment: .leading, spacing: 6) {
                    if let selectedExercise {
                        Text(selectedExercise.exercise.localizedTitle)
                            .font(.headline)
                            .foregroundStyle(.primary)
                            .lineLimit(2)
                            .multilineTextAlignment(.leading)
                        
                        if let variationTitle = selectedExercise.exercise.exerciseVariations.first?.localizedTitle, !variationTitle.isEmpty {
                            Label(variationTitle, systemImage: "slider.horizontal.3")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                                .truncationMode(.tail)
                        } else {
                            Text("Вариация не выбрана")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    } else {
                        Text("Нет выбранного упражнения")
                            .font(.headline)
                            .foregroundStyle(.primary)
                        Text("Нажмите, чтобы выбрать")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.headline)
                    .foregroundStyle(.tertiary)
            }
            .padding(16)
            .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .strokeBorder(.quaternary, lineWidth: 1)
            }
            .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 4)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(selectedExercise == nil ? "Выбрать упражнение" : "Изменить упражнение")
    }
    
    private var primaryActions: some View {
        VStack(spacing: 12) {
            Button {
                showExercisePicker = true
            } label: {
                Label("Изменить упражнение", systemImage: "arrow.triangle.2.circlepath")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(Capsule().fill(Color.accentColor))
                    .foregroundColor(.white)
            }
            .buttonStyle(.plain)
            .shadow(color: Color.accentColor.opacity(0.25), radius: 6, x: 0, y: 3)
            
            if let selectedExercise {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Краткая информация")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.secondary)
                    HStack(spacing: 8) {
                        Image(systemName: "clock")
                            .foregroundStyle(.secondary)
                        Text("История: недавние — \(viewModel.resentlyViewed.prefix(3).map { $0.localizedTitle }.joined(separator: ", "))")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                            .lineLimit(2)
                            .multilineTextAlignment(.leading)
                            .accessibilityLabel("Недавно открытые упражнения")
                    }
                    
                    HStack(spacing: 8) {
                        Image(systemName: "list.bullet")
                            .foregroundStyle(.secondary)
                        Text("Выбрано: \(selectedExercise.exercise.localizedTitle)")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                            .lineLimit(2)
                            .multilineTextAlignment(.leading)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(14)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                .overlay {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .strokeBorder(.quaternary, lineWidth: 1)
                }
            }
        }
    }
}
