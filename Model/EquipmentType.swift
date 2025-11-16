import Foundation


//MARK: - EquipmentType
enum EquipmentType: String, Codable, CaseIterable, Identifiable, Hashable, LocalizedTitle {
    var id: String { self.rawValue }
    
    case barbell = "barbell"
    case plateSet = "plateSet"
    case smithMachine = "smithMachine"
    case trapBar = "trapBar"
    case landmine = "landmine"
    case sled = "sled"
    case plateLoadedMachine = "plateLoadedMachine"
    case selectorizedMachine = "selectorizedMachine"
    case cableMachine = "cableMachine"
    case assistedMachine = "assistedMachine"
    case adjustableDumbbells = "adjustableDumbbells"
    case fixedDumbbells = "fixedDumbbells"
    case kettlebell = "kettlebell"
    case medicineBall = "medicineBall"
    case band = "band"
    case sandbag = "sandbag"
    case weightedVest = "weightedVest"
    case ankleWeight = "ankleWeight"
    case suspensionStraps = "suspensionStraps"
    case ropes = "ropes"
    case atlasStone = "atlasStone"
    case verticalClimber = "verticalClimber"
    case jacobsLadder = "jacobsLadder"
    case accessory = "accessory"
    case selfBody = "selfBody"
    case treadmill = "treadmill"
    case stationaryBike = "stationaryBike"
    case rowingMachine = "rowingMachine"
    case stairStepper = "stairStepper"
    case airBike = "airBike"
    case skierg = "skierg"
    case balanceBoard = "balanceBoard"
    case foamRoller = "foamRoller"
    case yogaMat = "yogaMat"
    case bench = "bench"
    case platformStep = "platformStep"
    case pegboard = "pegboard"
    case sledTrainer = "sledTrainer"
    case weightedBelt = "weightedBelt"
    
    static var allCases: [EquipmentType] = [
        .barbell,
        .plateSet,
        .smithMachine,
        .trapBar,
        .landmine,
        .sled,
        .plateLoadedMachine,
        .selectorizedMachine,
        .cableMachine,
        .assistedMachine,
        .adjustableDumbbells,
        .fixedDumbbells,
        .kettlebell,
        .medicineBall,
        .band,
        .sandbag,
        .weightedVest,
        .ankleWeight,
        .suspensionStraps,
        .ropes,
        .atlasStone,
        .verticalClimber,
        .jacobsLadder,
        .accessory,
        .selfBody,
        .treadmill,
        .stationaryBike,
        .rowingMachine,
        .stairStepper,
        .airBike,
        .skierg,
        .balanceBoard,
        .foamRoller,
        .yogaMat,
        .bench,
        .platformStep
    ]

    
    private static var translations: [EquipmentType: [String: String]] = {
        let dict: [EquipmentType: [String: String]] = [
            .barbell: ["en": "Barbell", "ru": "Штанга"],
            .plateSet: ["en": "Plate Set", "ru": "Набор блинов"],
            .smithMachine: ["en": "Smith Machine", "ru": "Смитт-машина"],
            .trapBar: ["en": "Trap Bar", "ru": "Трап-штанга"],
            .landmine: ["en": "Landmine", "ru": "Лэндмайн"],
            .sled: ["en": "Sled", "ru": "Санки"],
            .plateLoadedMachine: ["en": "Plate-Loaded Machine", "ru": "Тренажёр под блины"],
            .selectorizedMachine: ["en": "Selectorized Machine", "ru": "Блочный тренажёр с стеком"],
            .cableMachine: ["en": "Cable Machine", "ru": "Блочный тренажёр"],
            .assistedMachine: ["en": "Assisted Machine", "ru": "Тренажёр с ассистом"],
            .adjustableDumbbells: ["en": "Adjustable Dumbbells", "ru": "Регулируемые гантели"],
            .fixedDumbbells: ["en": "Fixed Dumbbells", "ru": "Фиксированные гантели"],
            .kettlebell: ["en": "Kettlebell", "ru": "Гиря"],
            .medicineBall: ["en": "Medicine Ball", "ru": "Медбол"],
            .band: ["en": "Resistance Band", "ru": "Эспандер"],
            .sandbag: ["en": "Sandbag", "ru": "Мешок"],
            .weightedVest: ["en": "Weighted Vest", "ru": "Жилет-утяжелитель"],
            .ankleWeight: ["en": "Ankle Weight", "ru": "Утяжелитель для ног/рук"],
            .suspensionStraps: ["en": "Suspension Straps", "ru": "Петли/TRX"],
            .ropes: ["en": "Battle Ropes", "ru": "Канаты"],
            .atlasStone: ["en": "Atlas Stone", "ru": "Камень Атласа"],
            .verticalClimber: ["en": "Vertical Climber", "ru": "Вертикальный степпер"],
            .jacobsLadder: ["en": "Jacob's Ladder", "ru": "Лестница Якоба"],
            .accessory: ["en": "Accessory", "ru": "Аксессуар"],
            .selfBody: ["en": "Body Weight", "ru": "Собственный вес"],
            .treadmill: ["en": "Treadmill", "ru": "Беговая дорожка"],
            .stationaryBike: ["en": "Stationary Bike", "ru": "Велотренажёр"],
            .rowingMachine: ["en": "Rowing Machine", "ru": "Гребной тренажёр"],
            .stairStepper: ["en": "Stair Stepper", "ru": "Степпер"],
            .airBike: ["en": "Air Bike", "ru": "Воздушный велотренажёр"],
            .skierg: ["en": "SkiErg", "ru": "СкиЭрг"],
            .balanceBoard: ["en": "Balance Board", "ru": "Балансборд"],
            .foamRoller: ["en": "Foam Roller", "ru": "Массажный ролик"],
            .yogaMat: ["en": "Yoga Mat", "ru": "Коврик для йоги"],
            .bench: ["en": "Bench", "ru": "Скамья"],
            .platformStep: ["en": "Platform Step", "ru": "Платформа степ"],
        ]
        return dict
    }()

    func localizedTitle() -> String {
        let currentLanguage = Locale.preferredLanguages.first?.components(separatedBy: "-").first ?? "en"
        return Self.translations[self]?[currentLanguage] ?? "Unknown"
    }
}
