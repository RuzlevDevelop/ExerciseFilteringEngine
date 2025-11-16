
import SwiftUI

@main
struct ExercisePickerApp: App {
    @StateObject var ViewModel = PickerViewModel()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(ViewModel)
        }
    }
}
