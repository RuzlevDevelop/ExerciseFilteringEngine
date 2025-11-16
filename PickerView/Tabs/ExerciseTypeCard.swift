
import SwiftUI
// MARK: ExerciseTypeView
struct ExerciseTypeView: View {
    @EnvironmentObject var viewModel: PickerViewModel
    let onExerciseSelected: (ExerciseWithParameters) -> Void
    
    private let columns: [GridItem] = Array(repeating: GridItem(.flexible(), spacing: 12), count: 3)
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(ExerciseType.allCases, id: \.self) { type in
                    ExerciseTypeCard(
                        icon: type.sfSymbol,
                        title: type.localizedTitle(),
                        isSelected: viewModel.filters.typeOfExercise.contains(type)
                    )
                    .onTapGesture {
                        toggle(type)
                    }
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel(type.localizedTitle())
                    .accessibilityAddTraits(viewModel.filters.typeOfExercise.contains(type) ? .isSelected : [])
                }
            }
            .padding(.horizontal)
            .padding(.top, 8)
        }
    }
    
    private func toggle(_ type: ExerciseType) {
        var f = viewModel.filters
        if f.typeOfExercise.contains(type) {
            f.typeOfExercise.remove(type)
        } else {
            f.typeOfExercise.insert(type)
        }
        f.recalc()
        viewModel.filters = f
    }
}

struct ExerciseTypeCard: View {
    @EnvironmentObject var viewModel: PickerViewModel
    let icon: String
    let title: String
    let isSelected: Bool
    private let cardHeight: CGFloat = 110
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 28, weight: .semibold))
                .symbolRenderingMode(.hierarchical)
                .frame(height: 34) // стабилизируем зону иконки
            // Текст в две строки максимум, центрируем
            Text(title)
                .font(.footnote)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.85)
                .frame(maxWidth: .infinity, alignment: .center)
        }
        .frame(maxWidth: .infinity)
        .frame(height: cardHeight) // фиксируем высоту карточки
        .padding(.horizontal, 8)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(isSelected ? Color.blue : Color(.secondarySystemBackground))
        )
        .foregroundStyle(isSelected ? .white : .primary)
        .overlay(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .stroke(isSelected ? Color.blue.opacity(0.001) : Color.gray.opacity(0.15), lineWidth: 1)
        )
        .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        .animation(.easeInOut(duration: 0.15), value: isSelected)
    }
}
