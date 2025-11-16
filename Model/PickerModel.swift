import Foundation

//MARK: - BaseExercise
struct BaseExercise: Codable, Identifiable, Equatable, Hashable {
    let id: String
    let createdBy: String //userID, or system
    let shared: Bool
    let name: [String:String]
    var exerciseVariations: [ExerciseVariations]
    // Вернули mainGroup, т.к. UI на него опирается
    var mainGroup: [MuscleGroup]
    let typeOfExercise: [ExerciseType]
    let difficulty: ExerciseDifficulty
    
    //ключи
    enum CodingKeys: String, CodingKey {
        case id, createdBy, shared, name, exerciseVariations,
             mainGroup,
             typeOfExercise, difficulty
    }
    
    init(id: String,
         createdBy: String,
         shared: Bool,
         name: [String : String],
         exerciseVariations: [ExerciseVariations],
         mainGroup: [MuscleGroup],
         typeOfExercise: [ExerciseType],
         difficulty: ExerciseDifficulty) {
        self.id = id
        self.createdBy = createdBy
        self.shared = shared
        self.name = name
        self.exerciseVariations = exerciseVariations
        self.mainGroup = mainGroup
        self.typeOfExercise = typeOfExercise
        self.difficulty = difficulty
    }
    
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(String.self, forKey: .id)
        createdBy = try c.decode(String.self, forKey: .createdBy)
        shared = try c.decode(Bool.self, forKey: .shared)
        name = try c.decode([String:String].self, forKey: .name)
        exerciseVariations = try c.decode([ExerciseVariations].self, forKey: .exerciseVariations)
        mainGroup = (try? c.decode([MuscleGroup].self, forKey: .mainGroup)) ?? []
        typeOfExercise = try c.decode([ExerciseType].self, forKey: .typeOfExercise)
        difficulty = try c.decode(ExerciseDifficulty.self, forKey: .difficulty)
    }
    
    var localizedTitle: String {
        let currentLanguage = Locale.preferredLanguages.first?.components(separatedBy: "-").first ?? "en"
        return name[currentLanguage] ?? name["en"] ?? "Unknown Exercise"
    }
}



//MARK: - ExerciseVariations
struct ExerciseVariations: Codable, Identifiable, Equatable, Hashable{
    let id: String
    var name: [String:String]
    let icon: String
    let description: [String:String]
    var agonistMuscles: [Muscles]
    var synergistMuscle: [Muscles]
    var antagonistMuscles: [Muscles]
    var equipment: [EquipmentType]
    let baseMet: Double
    let bodyWeightPercentage: Double
    let videoURL: String?
    let isTrainerOnly: Bool
    let isUnilateral: Bool
    
    //ключи
    enum CodingKeys: String, CodingKey {
        case id, name, icon, description,
             agonistMuscles, synergistMuscle, antagonistMuscles,
             equipment, baseMet,
             bodyWeightPercentage, videoURL, isTrainerOnly, isUnilateral
    }
    
    init(id: String,
         name: [String : String],
         icon: String,
         description: [String : String],
         agonistMuscles: [Muscles],
         synergistMuscle: [Muscles],
         antagonistMuscles: [Muscles],
         equipment: [EquipmentType],
         baseMet: Double,
         bodyWeightPercentage: Double,
         videoURL: String?,
         isTrainerOnly: Bool,
         isUnilateral: Bool) {
        self.id = id
        self.name = name
        self.icon = icon
        self.description = description
        self.agonistMuscles = agonistMuscles
        self.synergistMuscle = synergistMuscle
        self.antagonistMuscles = antagonistMuscles
        self.equipment = equipment
        self.baseMet = baseMet
        self.bodyWeightPercentage = bodyWeightPercentage
        self.videoURL = videoURL
        self.isTrainerOnly = isTrainerOnly
        self.isUnilateral = isUnilateral
    }
    
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(String.self, forKey: .id)
        name = try c.decode([String:String].self, forKey: .name)
        icon = try c.decode(String.self, forKey: .icon)
        description = try c.decode([String:String].self, forKey: .description)
        // Безопасные значения по умолчанию для мышц
        agonistMuscles = (try? c.decode([Muscles].self, forKey: .agonistMuscles)) ?? []
        synergistMuscle = (try? c.decode([Muscles].self, forKey: .synergistMuscle)) ?? []
        antagonistMuscles = (try? c.decode([Muscles].self, forKey: .antagonistMuscles)) ?? []
        equipment = try c.decode([EquipmentType].self, forKey: .equipment)
        baseMet = try c.decode(Double.self, forKey: .baseMet)
        bodyWeightPercentage = try c.decode(Double.self, forKey: .bodyWeightPercentage)
        videoURL = try? c.decode(String.self, forKey: .videoURL)
        isTrainerOnly = try c.decode(Bool.self, forKey: .isTrainerOnly)
        isUnilateral = try c.decode(Bool.self, forKey: .isUnilateral)
    }
    
    var localizedTitle: String {
        let currentLanguage = Locale.preferredLanguages.first?.components(separatedBy: "-").first ?? "en"
        return name[currentLanguage] ?? name["en"] ?? "Unknown variant"
    }
    var localizedDescription: String {
        let currentLanguage = Locale.preferredLanguages.first?.components(separatedBy: "-").first ?? "en"
        return description[currentLanguage] ?? description["en"] ?? "No description available"
    }
}

//MARK: - ExerciseDifficulty
enum ExerciseDifficulty: String, Codable, CaseIterable, Identifiable, Hashable, LocalizedTitle {
    var id: String { self.rawValue }

    case basic = "Basic"
    case beginner = "Beginner"
    case intermediate = "Intermediate"
    case skilled = "Skilled"
    case advanced = "Advanced"
    case professional = "Professional"
    
    private var translations: [String: String] {
        switch self {
        case .basic:
            return ["en": "Basic", "ru": "Базовый"]
        case .beginner:
            return ["en": "Beginner", "ru": "Начинающий"]
        case .intermediate:
            return ["en": "Intermediate", "ru": "Средний"]
        case .skilled:
            return ["en": "Skilled", "ru": "Опытный"]
        case .advanced:
            return ["en": "Advanced", "ru": "Продвинутый"]
        case .professional:
            return ["en": "Professional", "ru": "Профессиональный"]
        }
    }

    func localizedTitle() -> String {
        let currentLanguage = Locale.preferredLanguages.first?.components(separatedBy: "-").first ?? "en"
        return translations[currentLanguage] ?? translations["en"] ?? "Unknown variant"
    }
}

//заглушка
struct Parameters: Codable, Hashable {
    // Расширите по необходимости
}

struct ExerciseWithParameters: Codable, Hashable {
    var exercise: BaseExercise
    var parameters: Parameters
}

enum Chip: Hashable {
    case muscleGroup(DiscreteMuscleGroup)
    case agonist(Muscles)
    case synergist(Muscles)
    case antagonist(Muscles)
    case difficulty(ExerciseDifficulty)
    case type(ExerciseType)
    case equipmentType(EquipmentType)
    case equipmentNeeded

    var title: String {
        switch self {
        case .muscleGroup(let v): return v.localizedTitle()
        case .agonist(let v): return v.localizedTitle()
        case .synergist(let v): return v.localizedTitle()
        case .antagonist(let v): return v.localizedTitle()
        case .difficulty(let v): return v.localizedTitle()
        case .type(let v): return v.localizedTitle()
        case .equipmentType(let v): return v.localizedTitle()
        case .equipmentNeeded: return String(localized: "Без оборудования")
        }
    }
}
