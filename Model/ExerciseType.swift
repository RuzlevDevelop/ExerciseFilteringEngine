
import Foundation

//MARK: - ExerciseType
enum ExerciseType: String, Codable, CaseIterable, Identifiable, Hashable, LocalizedTitle {
    var id: String { self.rawValue }        
        case isolated = "Isolated"
        case compound = "Compound"
        case functional = "Functional"
        case cardio = "Cardio"
        case dynamic = "Dynamic"
        case plyometric = "Plyometric"
        case balance = "Balance"
        case stretch = "Stretch"
    
    
    private var translations: [String: String] {
        switch self {
        case .isolated:
            return ["en": "Isolated", "ru": "Изолирующие"]
        case .compound:
            return ["en": "Compound", "ru": "Составные"]
        case .functional:
            return ["en": "Functional", "ru": "Функциональные"]
        case .cardio:
            return ["en": "Cardio", "ru": "Кардио"]
        case .dynamic:
            return ["en": "Dynamic", "ru": "Динамические"]
        case .plyometric:
            return ["en": "Plyometric", "ru": "Плиометрические"]
        case .balance:
            return ["en": "Balance", "ru": "На баланс"]
        case .stretch:
            return ["en": "Stretch", "ru": "Растяжка"]
        }
    }
    
    func localizedTitle() -> String {
        let currentLanguage = Locale.preferredLanguages.first?.components(separatedBy: "-").first ?? "en"
        return translations[currentLanguage] ?? rawValue
    }
    
    var description: String {
        switch self {
        case .isolated:
            return "Изолирующие упражнения фокусируются на одной группе мышц или одном суставе."
        case .compound:
            return "Составные упражнения объединяют несколько движений и задействуют множество мышц."
        case .functional:
            return "Функциональные упражнения имитируют движения из повседневной жизни или спорта."
        case .cardio:
            return "Циклические упражнения направлены на развитие выносливости и работу сердечно-сосудистой системы."
        case .dynamic:
            return "Динамические упражнения включают движение через полный амплитудный диапазон."
        case .plyometric:
            return "Плиометрические упражнения направлены на развитие взрывной силы."
        case .balance:
            return "Упражнения на баланс развивают чувство равновесия и контроль над телом."
        case .stretch:
            return "Растяжечные упражнения увеличивают гибкость мышц и связок."
        }
    }
    
    var sfSymbol: String {
        switch self {
        case .isolated: return "scope"
        case .compound: return "square.grid.2x2"
        case .functional: return "figure.strengthtraining.functional"
        case .cardio: return "heart.circle"
        case .dynamic: return "forward.circle"
        case .plyometric: return "bolt.circle"
        case .balance: return "figure.mind.and.body"
        case .stretch: return "figure.flexibility"
        }
    }
}
