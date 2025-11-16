
import SwiftUI

struct HistoryView: View {
    @EnvironmentObject var viewModel: PickerViewModel
    let onExerciseSelected: (ExerciseWithParameters) -> Void

    var body: some View {
        Group{
            if viewModel.resentlyViewed.isEmpty {
                if #available(iOS 17.0, *) {
                    ContentUnavailableView(
                        "Истории пока нет",
                        systemImage: "clock.arrow.circlepath",
                        description: Text("Здесь появятся недавно просмотренные упражнения. Откройте список и выберите любое упражнение — мы запомним его для быстрого доступа.")
                    )
                } else {
                    VStack(alignment: .center, spacing: 10) {
                        Image(systemName: "clock.arrow.circlepath")
                            .font(.largeTitle)
                            .foregroundStyle(.secondary)
                        Text("Истории пока нет")
                            .font(.headline)
                        Text("Здесь появятся недавно просмотренные упражнения. Откройте список и выберите любое упражнение — мы запомним его для быстрого доступа.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.vertical, 32)
                }
            } else {
                FilteredExerciseListView(
                    onExerciseSelected: { onExerciseSelected($0) },
                    mappingType: .oneLine,
                    initialExercises: viewModel.resentlyViewed
                )
                .environmentObject(viewModel)
            }
        }
    }
}
