
import Foundation
enum Muscles: String, Codable, CaseIterable, Identifiable, Hashable, LocalizedTitle {
    var id: String { self.rawValue }
    // Грудные мышцы
    case pectoralisMajor
    case pectoralisMinor
    
    // Спина
    case trapezius
    case latissimusDorsi
    case rhomboideusMajor
    case rhomboideusMinor
    case erectorSpinae
    case multifidus
    case quadratusLumborum
    case levatorScapulae
    case teresMajor
    case teresMinor
    case infraspinatus
    case supraspinatus
    case subscapularis
    case rotatores
    case interspinales
    case intertransversarii
    
    // Плечи
    case deltoideusAnterior
    case deltoideusLateral
    case deltoideusPosterior
    
    // Руки
    case bicepsBrachii
    case tricepsBrachii
    case brachialis
    case coracobrachialis
    
    // Предплечья
    case brachioradialis
    case pronatorTeres
    case supinator
    case flexorCarpiRadialis
    case flexorCarpiRadialisLongus
    case flexorCarpiUlnaris
    case extensorCarpiRadialisLongus
    case extensorCarpiRadialisBrevis
    case extensorCarpiUlnaris
    case flexorDigitorumSuperficialis
    case flexorDigitorumProfundus
    case extensorDigitorum
    case flexorPollicisLongus
    case extensorPollicisLongus
    case abductorPollicisLongus
    case extensorPollicisBrevis
    case palmarisLongus
    case palmarInterossei
    case dorsalInterossei
    case lumbricales
    
    // Корпус и пресс
    case rectusAbdominis
    case obliquusExternusAbdominis
    case obliquusInternusAbdominis
    case transversusAbdominis
    case serratusAnterior
    case serratusPosteriorSuperior
    case serratusPosteriorInferior
    case diaphragm
    case intercostals
    case obliquusCapitisSuperior
    case obliquusCapitisInferior
    
    // Ягодицы и таз
    case gluteusMaximus
    case gluteusMedius
    case gluteusMinimus
    case piriformis
    case tensorFasciaeLatae
    case iliopsoas
    case adductorLongus
    case adductorBrevis
    case adductorMagnus
    case gracilis
    case pectineus
    case sartorius
    
    // Ноги
    case quadricepsFemoris
    case rectusFemoris
    case vastusLateralis
    case vastusMedialis
    case vastusIntermedius
    case bicepsFemoris
    case semitendinosus
    case semimembranosus
    case gastrocnemius
    case soleus
    case tibialisAnterior
    case peroneusLongus
    case peroneusBrevis
    case extensorHallucisLongus
    case flexorHallucisLongus
    case extensorDigitorumLongus
    case flexorDigitorumLongus
    case plantaris
    case popliteus
    case tibialisPosterior
    case flexorDigitorumBrevis
    case extensorDigitorumBrevis
    
    // Шея
    case sternocleidomastoideus
    case scaleni
    case longusColli
    case longusCapitis

    var translations: [Muscles: [String: String]] {
        [
            .pectoralisMajor: ["en":"Pectoralis Major","ru":"Большая грудная мышца"],
            .pectoralisMinor: ["en":"Pectoralis Minor","ru":"Малая грудная мышца"],
            .trapezius: ["en":"Trapezius","ru":"Трапециевидная мышца"],
            .latissimusDorsi: ["en":"Latissimus Dorsi","ru":"Широчайшая мышца спины"],
            .rhomboideusMajor: ["en":"Rhomboideus Major","ru":"Большая ромбовидная мышца"],
            .rhomboideusMinor: ["en":"Rhomboideus Minor","ru":"Малая ромбовидная мышца"],
            .erectorSpinae: ["en":"Erector Spinae","ru":"Выпрямляющая мышца спины"],
            .multifidus: ["en":"Multifidus","ru":"Многораздельная мышца"],
            .quadratusLumborum: ["en":"Quadratus Lumborum","ru":"Квадратная мышца поясницы"],
            .levatorScapulae: ["en":"Levator Scapulae","ru":"Мышца, поднимающая лопатку"],
            .teresMajor: ["en":"Teres Major","ru":"Большая круглая мышца"],
            .teresMinor: ["en":"Teres Minor","ru":"Малая круглая мышца"],
            .infraspinatus: ["en":"Infraspinatus","ru":"Подостная мышца"],
            .supraspinatus: ["en":"Supraspinatus","ru":"Надостная мышца"],
            .subscapularis: ["en":"Subscapularis","ru":"Подлопаточная мышца"],
            .rotatores: ["en":"Rotatores","ru":"Вращающие мышцы"],
            .interspinales: ["en":"Interspinales","ru":"Межостистые мышцы"],
            .intertransversarii: ["en":"Intertransversarii","ru":"Межпоперечные мышцы"],
            .deltoideusAnterior: ["en":"Deltoideus Anterior","ru":"Передний пучок дельтовидной мышцы"],
            .deltoideusLateral: ["en":"Deltoideus Lateral","ru":"Средний пучок дельтовидной мышцы"],
            .deltoideusPosterior: ["en":"Deltoideus Posterior","ru":"Задний пучок дельтовидной мышцы"],
            .bicepsBrachii: ["en":"Biceps Brachii","ru":"Двуглавая мышца плеча"],
            .tricepsBrachii: ["en":"Triceps Brachii","ru":"Трёхглавая мышца плеча"],
            .brachialis: ["en":"Brachialis","ru":"Плечевая мышца"],
            .coracobrachialis: ["en":"Coracobrachialis","ru":"Клювовидно-плечевая мышца"],
            .brachioradialis: ["en":"Brachioradialis","ru":"Плечелучевая мышца"],
            .pronatorTeres: ["en":"Pronator Teres","ru":"Круглый пронатор"],
            .supinator: ["en":"Supinator","ru":"Супинатор"],
            .flexorCarpiRadialis: ["en":"Flexor Carpi Radialis","ru":"Лучевой сгибатель запястья"],
            .flexorCarpiRadialisLongus: ["en":"Flexor Carpi Radialis Longus","ru":"Длинный лучевой сгибатель запястья"],
            .flexorCarpiUlnaris: ["en":"Flexor Carpi Ulnaris","ru":"Локтевой сгибатель запястья"],
            .extensorCarpiRadialisLongus: ["en":"Extensor Carpi Radialis Longus","ru":"Длинный лучевой разгибатель запястья"],
            .extensorCarpiRadialisBrevis: ["en":"Extensor Carpi Radialis Brevis","ru":"Короткий лучевой разгибатель запястья"],
            .extensorCarpiUlnaris: ["en":"Extensor Carpi Ulnaris","ru":"Локтевой разгибатель запястья"],
            .flexorDigitorumSuperficialis: ["en":"Flexor Digitorum Superficialis","ru":"Поверхностный сгибатель пальцев"],
            .flexorDigitorumProfundus: ["en":"Flexor Digitorum Profundus","ru":"Глубокий сгибатель пальцев"],
            .extensorDigitorum: ["en":"Extensor Digitorum","ru":"Разгибатель пальцев"],
            .flexorPollicisLongus: ["en":"Flexor Pollicis Longus","ru":"Длинный сгибатель большого пальца"],
            .extensorPollicisLongus: ["en":"Extensor Pollicis Longus","ru":"Длинный разгибатель большого пальца"],
            .abductorPollicisLongus: ["en":"Abductor Pollicis Longus","ru":"Длинная мышца, отводящая большой палец"],
            .extensorPollicisBrevis: ["en":"Extensor Pollicis Brevis","ru":"Короткий разгибатель большого пальца"],
            .palmarisLongus: ["en":"Palmaris Longus","ru":"Длинная ладонная мышца"],
            .palmarInterossei: ["en":"Palmar Interossei","ru":"Ладонные межкостные мышцы"],
            .dorsalInterossei: ["en":"Dorsal Interossei","ru":"Тыльные межкостные мышцы"],
            .lumbricales: ["en":"Lumbricales","ru":"Червеобразные мышцы"],
            .rectusAbdominis: ["en":"Rectus Abdominis","ru":"Прямая мышца живота"],
            .obliquusExternusAbdominis: ["en":"Obliquus Externus Abdominis","ru":"Наружная косая мышца живота"],
            .obliquusInternusAbdominis: ["en":"Obliquus Internus Abdominis","ru":"Внутренняя косая мышца живота"],
            .transversusAbdominis: ["en":"Transversus Abdominis","ru":"Поперечная мышца живота"],
            .serratusAnterior: ["en":"Serratus Anterior","ru":"Передняя зубчатая мышца"],
            .serratusPosteriorSuperior: ["en":"Serratus Posterior Superior","ru":"Задняя верхняя зубчатая мышца"],
            .serratusPosteriorInferior: ["en":"Serratus Posterior Inferior","ru":"Задняя нижняя зубчатая мышца"],
            .diaphragm: ["en":"Diaphragm","ru":"Диафрагма"],
            .intercostals: ["en":"Intercostals","ru":"Межреберные мышцы"],
            .obliquusCapitisSuperior: ["en":"Obliquus Capitis Superior","ru":"Верхняя косая мышца головы"],
            .obliquusCapitisInferior: ["en":"Obliquus Capitis Inferior","ru":"Нижняя косая мышца головы"],
            .gluteusMaximus: ["en":"Gluteus Maximus","ru":"Большая ягодичная мышца"],
            .gluteusMedius: ["en":"Gluteus Medius","ru":"Средняя ягодичная мышца"],
            .gluteusMinimus: ["en":"Gluteus Minimus","ru":"Малая ягодичная мышца"],
            .piriformis: ["en":"Piriformis","ru":"Грушевидная мышца"],
            .tensorFasciaeLatae: ["en":"Tensor Fasciae Latae","ru":"Напрягатель широкой фасции бедра"],
            .iliopsoas: ["en":"Iliopsoas","ru":"Подвздошно-поясничная мышца"],
            .adductorLongus: ["en":"Adductor Longus","ru":"Длинная приводящая мышца бедра"],
            .adductorBrevis: ["en":"Adductor Brevis","ru":"Короткая приводящая мышца бедра"],
            .adductorMagnus: ["en":"Adductor Magnus","ru":"Большая приводящая мышца бедра"],
            .gracilis: ["en":"Gracilis","ru":"Тонкая мышца"],
            .pectineus: ["en":"Pectineus","ru":"Гребенчатая мышца"],
            .sartorius: ["en":"Sartorius","ru":"Портняжная мышца"],
            .quadricepsFemoris: ["en":"Quadriceps Femoris","ru":"Четырёхглавая мышца бедра"],
            .rectusFemoris: ["en":"Rectus Femoris","ru":"Прямая мышца бедра"],
            .vastusLateralis: ["en":"Vastus Lateralis","ru":"Латеральная широкая мышца бедра"],
            .vastusMedialis: ["en":"Vastus Medialis","ru":"Медиальная широкая мышца бедра"],
            .vastusIntermedius: ["en":"Vastus Intermedius","ru":"Промежуточная широкая мышца бедра"],
            .bicepsFemoris: ["en":"Biceps Femoris","ru":"Двуглавая мышца бедра"],
            .semitendinosus: ["en":"Semitendinosus","ru":"Полусухожильная мышца"],
            .semimembranosus: ["en":"Semimembranosus","ru":"Полуперепончатая мышца"],
            .gastrocnemius: ["en":"Gastrocnemius","ru":"Икроножная мышца"],
            .soleus: ["en":"Soleus","ru":"Камбаловидная мышца"],
            .tibialisAnterior: ["en":"Tibialis Anterior","ru":"Передняя большеберцовая мышца"],
            .peroneusLongus: ["en":"Peroneus Longus","ru":"Длинная малоберцовая мышца"],
            .peroneusBrevis: ["en":"Peroneus Brevis","ru":"Короткая малоберцовая мышца"],
            .extensorHallucisLongus: ["en":"Extensor Hallucis Longus","ru":"Длинный разгибатель большого пальца стопы"],
            .flexorHallucisLongus: ["en":"Flexor Hallucis Longus","ru":"Длинный сгибатель большого пальца стопы"],
            .extensorDigitorumLongus: ["en":"Extensor Digitorum Longus","ru":"Длинный разгибатель пальцев стопы"],
            .flexorDigitorumLongus: ["en":"Flexor Digitorum Longus","ru":"Длинный сгибатель пальцев стопы"],
            .plantaris: ["en":"Plantaris","ru":"Подошвенная мышца"],
            .popliteus: ["en":"Popliteus","ru":"Подколенная мышца"],
            .tibialisPosterior: ["en":"Tibialis Posterior","ru":"Задняя большеберцовая мышца"],
            .flexorDigitorumBrevis: ["en":"Flexor Digitorum Brevis","ru":"Короткий сгибатель пальцев стопы"],
            .extensorDigitorumBrevis: ["en":"Extensor Digitorum Brevis","ru":"Короткий разгибатель пальцев стопы"],
            .sternocleidomastoideus: ["en":"Sternocleidomastoideus","ru":"Грудино-ключично-сосцевидная мышца"],
            .scaleni: ["en":"Scaleni","ru":"Лестничные мышцы"],
            .longusColli: ["en":"Longus Colli","ru":"Длинная мышца шеи"],
            .longusCapitis: ["en":"Longus Capitis","ru":"Длинная мышца головы"]
        ]
    }

    func localizedTitle() -> String {
        let currentLanguage = Locale.preferredLanguages.first?.components(separatedBy: "-").first ?? "en"
        return translations[self]?[currentLanguage] ?? self.rawValue
    }
}

//обобщенные группы для фильтров
enum MuscleGroup: String, Codable, CaseIterable, Identifiable, Hashable, LocalizedTitle {
    var id: String { self.rawValue }

    case chest
    case shoulders
    case back
    case arms
    case forearms
    case abs
    case glutes
    case legs
    case neck
    case fullBody
    
    var groopToDiscrete: [DiscreteMuscleGroup] {
        switch self {
        case .chest:
            return [.chest]
        case .shoulders:
            return [.shoulders, .traps]
        case .back:
            return [.upperBack, .lats, .lowerBack]
        case .arms:
            return [.biceps, .triceps]
        case .forearms:
            return [.forearms]
        case .abs:
            return [.abs, .obliques, .lowerBack]
        case .glutes:
            return [.glutes, .hipFlexors, .adductors]
        case .legs:
            return [.quadriceps, .hamstrings, .calves]
        case .neck:
            return [.neck]
        case .fullBody:
            return [
                .neck,
                .shoulders,
                .traps,
                .chest,
                .abs,
                .obliques,
                .lowerBack,
                .biceps,
                .triceps,
                .forearms,
                .upperBack,
                .lats,
                .glutes,
                .hipFlexors,
                .adductors,
                .quadriceps,
                .hamstrings,
                .calves
            ]
        }
    }

    var translations: [MuscleGroup: [String: String]] {
        [
            .chest: ["en": "Chest", "ru": "Грудь"],
            .shoulders: ["en": "Shoulders", "ru": "Плечи"],
            .back: ["en": "Back", "ru": "Спина"],
            .arms: ["en": "Arms", "ru": "Руки"],
            .forearms: ["en": "Forearms", "ru": "Предплечья"],
            .abs: ["en": "Abs", "ru": "Пресс"],
            .glutes: ["en": "Glutes", "ru": "Ягодицы"],
            .legs: ["en": "Legs", "ru": "Ноги"],
            .neck: ["en": "Neck", "ru": "Шея"],
            .fullBody: ["en": "Full body", "ru": "Все тело"]
        ]
    }

    func localizedTitle() -> String {
        let currentLanguage = Locale.preferredLanguages.first?.components(separatedBy: "-").first ?? "en"
        return translations[self]?[currentLanguage] ?? self.rawValue
    }
    
    var icon: String {
        switch self {
        case .abs: return "square.grid.3x3.middle.filled"
        case .chest: return "rectangle.split.3x1.fill"
        case .shoulders: return "circle.grid.2x2.fill"
        case .back: return "arrow.uturn.left.circle.fill"
        case .arms: return "figure.strengthtraining.traditional"
        case .forearms: return "dumbbell.fill"
        case .glutes: return "figure.run.circle.fill"
        case .legs: return "figure.walk"
        case .neck: return "figure.cooldown"
        case .fullBody: return "figure.strengthtraining.functional"
        }
    }
}

//группы в БД
enum DiscreteMuscleGroup: String, Codable, CaseIterable, Identifiable, Hashable, LocalizedTitle {
    var id: String { self.rawValue }
    
    var translations: [DiscreteMuscleGroup: [String: String]] {
        [
            // Шея и плечевой пояс
            .neck: ["en": "Neck", "ru": "Шея"],
            .shoulders: ["en": "Shoulders", "ru": "Плечи"],
            .traps: ["en": "Trapezius", "ru": "Трапеции"],

            // Грудь и корпус
            .chest: ["en": "Chest", "ru": "Грудь"],
            .abs: ["en": "Abs", "ru": "Пресс"],
            .obliques: ["en": "Obliques", "ru": "Косые"],
            .lowerBack: ["en": "Lower Back", "ru": "Поясница"],

            // Руки
            .biceps: ["en": "Biceps", "ru": "Бицепс"],
            .triceps: ["en": "Triceps", "ru": "Трицепс"],
            .forearms: ["en": "Forearms", "ru": "Предплечья"],

            // Спина
            .upperBack: ["en": "Upper Back", "ru": "Верх спины"],
            .lats: ["en": "Lats", "ru": "Широчайшие"],

            // Ягодицы и таз
            .glutes: ["en": "Glutes", "ru": "Ягодицы"],
            .hipFlexors: ["en": "Hip Flexors", "ru": "Сгибатели бедра"],
            .adductors: ["en": "Adductors", "ru": "Приводящие"],

            // Ноги
            .quadriceps: ["en": "Quadriceps", "ru": "Квадрицепс"],
            .hamstrings: ["en": "Hamstrings", "ru": "Задняя поверхность бедра"],
            .calves: ["en": "Calves", "ru": "Икры"]
        ]
    }

    func localizedTitle() -> String {
        let currentLanguage = Locale.preferredLanguages.first?.components(separatedBy: "-").first ?? "en"
        return translations[self]?[currentLanguage] ?? self.rawValue
    }
    
    // Шея и плечевой пояс
    case neck
    case shoulders
    case traps
    
    // Грудь и корпус
    case chest
    case abs
    case obliques
    case lowerBack
    
    // Руки
    case biceps
    case triceps
    case forearms
    
    // Спина
    case upperBack
    case lats
    
    // Ягодицы и таз
    case glutes
    case hipFlexors
    case adductors
    
    // Ноги
    case quadriceps
    case hamstrings
    case calves
    
    var groupToMuscles: [Self: [Muscles]] {
        [
            // Шея и плечевой пояс
            .neck: [.sternocleidomastoideus, .scaleni, .longusColli, .longusCapitis],
            .shoulders: [.deltoideusAnterior, .deltoideusLateral, .deltoideusPosterior],
            .traps: [.trapezius, .levatorScapulae],

            // Грудь и корпус
            .chest: [.pectoralisMajor, .pectoralisMinor, .serratusAnterior],
            .abs: [.rectusAbdominis, .transversusAbdominis, .intercostals, .diaphragm],
            .obliques: [.obliquusExternusAbdominis, .obliquusInternusAbdominis],
            .lowerBack: [.erectorSpinae, .quadratusLumborum, .multifidus, .rotatores, .interspinales, .intertransversarii, .serratusPosteriorInferior],

            // Руки
            .biceps: [.bicepsBrachii, .brachialis, .coracobrachialis],
            .triceps: [.tricepsBrachii],
            .forearms: [.brachioradialis, .pronatorTeres, .supinator, .flexorCarpiRadialis, .flexorCarpiRadialisLongus, .flexorCarpiUlnaris, .extensorCarpiRadialisLongus, .extensorCarpiRadialisBrevis, .extensorCarpiUlnaris, .flexorDigitorumSuperficialis, .flexorDigitorumProfundus, .extensorDigitorum, .flexorPollicisLongus, .extensorPollicisLongus, .abductorPollicisLongus, .extensorPollicisBrevis, .palmarisLongus, .palmarInterossei, .dorsalInterossei, .lumbricales],

            // Спина
            .upperBack: [.rhomboideusMajor, .rhomboideusMinor, .infraspinatus, .supraspinatus, .subscapularis, .teresMajor, .teresMinor, .serratusPosteriorSuperior],
            .lats: [.latissimusDorsi],

            // Ягодицы и таз
            .glutes: [.gluteusMaximus, .gluteusMedius, .gluteusMinimus, .piriformis],
            .hipFlexors: [.iliopsoas, .tensorFasciaeLatae, .sartorius, .pectineus],
            .adductors: [.adductorLongus, .adductorBrevis, .adductorMagnus, .gracilis],

            // Ноги
            .quadriceps: [.quadricepsFemoris, .rectusFemoris, .vastusLateralis, .vastusMedialis, .vastusIntermedius],
            .hamstrings: [.bicepsFemoris, .semitendinosus, .semimembranosus],
            .calves: [.gastrocnemius, .soleus, .plantaris, .tibialisPosterior, .popliteus, .tibialisAnterior, .peroneusLongus, .peroneusBrevis, .extensorHallucisLongus, .flexorHallucisLongus, .extensorDigitorumLongus, .flexorDigitorumLongus, .flexorDigitorumBrevis, .extensorDigitorumBrevis]
        ]
    }
}

