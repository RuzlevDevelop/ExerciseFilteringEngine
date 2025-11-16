
//зависимость мыщц, менять под страхом ректальной кары

import Foundation
struct MuscleRelations: Identifiable, Codable {
    var id = UUID().uuidString
    var agonists: Muscles
    var synergists: [Muscles]
    var antagonists: [Muscles]
    var mainGroup: [DiscreteMuscleGroup]
}

let muscleRelations: [MuscleRelations] = [

    // MARK: - Chest
    MuscleRelations(
        agonists: Muscles.pectoralisMajor,
        synergists: [Muscles.deltoideusAnterior, Muscles.tricepsBrachii, Muscles.serratusAnterior],
        antagonists: [Muscles.latissimusDorsi, Muscles.trapezius],
        mainGroup: [DiscreteMuscleGroup.chest]
    ),
    MuscleRelations(
        agonists: Muscles.pectoralisMinor,
        synergists: [Muscles.serratusAnterior],
        antagonists: [Muscles.rhomboideusMajor, Muscles.trapezius],
        mainGroup: [DiscreteMuscleGroup.chest]
    ),

    // MARK: - Back
    MuscleRelations(
        agonists: Muscles.latissimusDorsi,
        synergists: [Muscles.bicepsBrachii, Muscles.deltoideusAnterior, Muscles.teresMajor, Muscles.rhomboideusMajor],
        antagonists: [Muscles.pectoralisMajor, Muscles.pectoralisMinor],
        mainGroup: [DiscreteMuscleGroup.lats]
    ),
    MuscleRelations(
        agonists: Muscles.trapezius,
        synergists: [Muscles.rhomboideusMajor, Muscles.levatorScapulae],
        antagonists: [Muscles.pectoralisMinor, Muscles.serratusAnterior],
        mainGroup: [DiscreteMuscleGroup.traps]
    ),
    MuscleRelations(
        agonists: Muscles.erectorSpinae,
        synergists: [Muscles.gluteusMaximus, Muscles.bicepsFemoris, Muscles.quadratusLumborum],
        antagonists: [Muscles.rectusAbdominis],
        mainGroup: [DiscreteMuscleGroup.lowerBack]
    ),

    // MARK: - Shoulders
    MuscleRelations(
        agonists: Muscles.deltoideusAnterior,
        synergists: [Muscles.pectoralisMajor, Muscles.tricepsBrachii],
        antagonists: [Muscles.deltoideusPosterior, Muscles.latissimusDorsi],
        mainGroup: [DiscreteMuscleGroup.shoulders, DiscreteMuscleGroup.chest]
    ),
    MuscleRelations(
        agonists: Muscles.deltoideusLateral,
        synergists: [Muscles.supraspinatus, Muscles.trapezius],
        antagonists: [Muscles.latissimusDorsi, Muscles.pectoralisMajor],
        mainGroup: [DiscreteMuscleGroup.shoulders]
    ),
    MuscleRelations(
        agonists: Muscles.deltoideusPosterior,
        synergists: [Muscles.infraspinatus, Muscles.teresMinor, Muscles.rhomboideusMajor],
        antagonists: [Muscles.deltoideusAnterior, Muscles.pectoralisMajor],
        mainGroup: [DiscreteMuscleGroup.shoulders]
    ),

    // MARK: - Arms
    MuscleRelations(
        agonists: Muscles.bicepsBrachii,
        synergists: [Muscles.brachialis, Muscles.brachioradialis],
        antagonists: [Muscles.tricepsBrachii],
        mainGroup: [DiscreteMuscleGroup.biceps]
    ),
    MuscleRelations(
        agonists: Muscles.tricepsBrachii,
        synergists: [Muscles.deltoideusAnterior],
        antagonists: [Muscles.bicepsBrachii],
        mainGroup: [DiscreteMuscleGroup.triceps, DiscreteMuscleGroup.chest]
    ),

    // MARK: - Core
    MuscleRelations(
        agonists: Muscles.rectusAbdominis,
        synergists: [Muscles.obliquusExternusAbdominis, Muscles.obliquusInternusAbdominis, Muscles.transversusAbdominis],
        antagonists: [Muscles.erectorSpinae],
        mainGroup: [DiscreteMuscleGroup.abs]
    ),
    MuscleRelations(
        agonists: Muscles.obliquusExternusAbdominis,
        synergists: [Muscles.obliquusInternusAbdominis, Muscles.rectusAbdominis],
        antagonists: [Muscles.erectorSpinae],
        mainGroup: [DiscreteMuscleGroup.obliques]
    ),
    MuscleRelations(
        agonists: Muscles.transversusAbdominis,
        synergists: [Muscles.obliquusInternusAbdominis, Muscles.obliquusExternusAbdominis],
        antagonists: [Muscles.erectorSpinae],
        mainGroup: [DiscreteMuscleGroup.abs]
    ),

    // MARK: - Legs
    MuscleRelations(
        agonists: Muscles.quadricepsFemoris,
        synergists: [Muscles.sartorius, Muscles.tensorFasciaeLatae],
        antagonists: [Muscles.bicepsFemoris, Muscles.gluteusMaximus],
        mainGroup: [DiscreteMuscleGroup.quadriceps]
    ),
    MuscleRelations(
        agonists: Muscles.bicepsFemoris,
        synergists: [Muscles.gluteusMaximus, Muscles.adductorMagnus],
        antagonists: [Muscles.quadricepsFemoris],
        mainGroup: [DiscreteMuscleGroup.hamstrings]
    ),
    MuscleRelations(
        agonists: Muscles.gluteusMaximus,
        synergists: [Muscles.bicepsFemoris, Muscles.erectorSpinae, Muscles.adductorMagnus],
        antagonists: [Muscles.iliopsoas, Muscles.sartorius, Muscles.tensorFasciaeLatae, Muscles.pectineus],
        mainGroup: [DiscreteMuscleGroup.glutes]
    ),
    MuscleRelations(
        agonists: Muscles.gastrocnemius,
        synergists: [Muscles.soleus],
        antagonists: [Muscles.tibialisAnterior],
        mainGroup: [DiscreteMuscleGroup.calves]
    ),
    MuscleRelations(
        agonists: Muscles.tibialisAnterior,
        synergists: [],
        antagonists: [Muscles.gastrocnemius, Muscles.soleus],
        mainGroup: [DiscreteMuscleGroup.calves]
    ),

    // MARK: - Neck
    MuscleRelations(
        agonists: Muscles.sternocleidomastoideus,
        synergists: [Muscles.scaleni, Muscles.longusColli],
        antagonists: [Muscles.levatorScapulae],
        mainGroup: [DiscreteMuscleGroup.neck]
    ),
    MuscleRelations(
        agonists: Muscles.levatorScapulae,
        synergists: [Muscles.trapezius],
        antagonists: [Muscles.sternocleidomastoideus],
        mainGroup: [DiscreteMuscleGroup.neck]
    ),

    // MARK: - Auto-complete coverage for remaining muscles
    // NOTE: Minimal, conservative relations; adjust synergists/antagonists later as needed.

    // Back/core deep stabilizers
    MuscleRelations(
        agonists: Muscles.multifidus,
        synergists: [Muscles.erectorSpinae, Muscles.quadratusLumborum],
        antagonists: [Muscles.rectusAbdominis],
        mainGroup: [DiscreteMuscleGroup.lowerBack]
    ),
    MuscleRelations(
        agonists: Muscles.subscapularis,
        synergists: [Muscles.pectoralisMajor, Muscles.latissimusDorsi],
        antagonists: [Muscles.infraspinatus, Muscles.teresMinor],
        mainGroup: [DiscreteMuscleGroup.upperBack]
    ),

    // Glutes and deep hip rotators
    MuscleRelations(
        agonists: Muscles.gluteusMedius,
        synergists: [Muscles.gluteusMinimus, Muscles.tensorFasciaeLatae],
        antagonists: [Muscles.adductorMagnus],
        mainGroup: [DiscreteMuscleGroup.glutes]
    ),
    MuscleRelations(
        agonists: Muscles.gluteusMinimus,
        synergists: [Muscles.gluteusMedius],
        antagonists: [Muscles.adductorMagnus],
        mainGroup: [DiscreteMuscleGroup.glutes]
    ),
    MuscleRelations(
        agonists: Muscles.piriformis,
        synergists: [Muscles.gluteusMedius, Muscles.gluteusMinimus],
        antagonists: [Muscles.adductorMagnus],
        mainGroup: [DiscreteMuscleGroup.glutes]
    ),

    // Medial thigh
    MuscleRelations(
        agonists: Muscles.gracilis,
        synergists: [Muscles.adductorMagnus, Muscles.pectineus],
        antagonists: [Muscles.gluteusMedius, Muscles.gluteusMinimus],
        mainGroup: [DiscreteMuscleGroup.adductors]
    ),

    // Lower leg - lateral compartment
    MuscleRelations(
        agonists: Muscles.peroneusLongus,
        synergists: [Muscles.peroneusBrevis],
        antagonists: [Muscles.tibialisAnterior],
        mainGroup: [DiscreteMuscleGroup.calves]
    ),
    MuscleRelations(
        agonists: Muscles.peroneusBrevis,
        synergists: [Muscles.peroneusLongus],
        antagonists: [Muscles.tibialisAnterior],
        mainGroup: [DiscreteMuscleGroup.calves]
    ),

    // Foot/toe extensors & flexors
    MuscleRelations(
        agonists: Muscles.extensorHallucisLongus,
        synergists: [Muscles.tibialisAnterior],
        antagonists: [Muscles.flexorHallucisLongus],
        mainGroup: [DiscreteMuscleGroup.calves]
    ),
    MuscleRelations(
        agonists: Muscles.flexorHallucisLongus,
        synergists: [Muscles.gastrocnemius, Muscles.soleus],
        antagonists: [Muscles.extensorHallucisLongus],
        mainGroup: [DiscreteMuscleGroup.calves]
    ),
    MuscleRelations(
        agonists: Muscles.extensorDigitorumLongus,
        synergists: [Muscles.tibialisAnterior],
        antagonists: [Muscles.flexorDigitorumLongus],
        mainGroup: [DiscreteMuscleGroup.calves]
    ),
    MuscleRelations(
        agonists: Muscles.flexorDigitorumLongus,
        synergists: [Muscles.gastrocnemius, Muscles.soleus],
        antagonists: [Muscles.extensorDigitorumLongus],
        mainGroup: [DiscreteMuscleGroup.calves]
    ),

    // Neck deep flexor
    MuscleRelations(
        agonists: Muscles.longusCapitis,
        synergists: [Muscles.longusColli],
        antagonists: [Muscles.levatorScapulae, Muscles.trapezius],
        mainGroup: [DiscreteMuscleGroup.neck]
    ),

    // Breathing & thorax
    MuscleRelations(
        agonists: Muscles.intercostals,
        synergists: [Muscles.serratusAnterior, Muscles.pectoralisMinor],
        antagonists: [],
        mainGroup: [DiscreteMuscleGroup.abs]
    ),
    MuscleRelations(
        agonists: Muscles.diaphragm,
        synergists: [],
        antagonists: [],
        mainGroup: [DiscreteMuscleGroup.abs]
    ),

    // Meta/auxiliary groups (keep minimal but present)
    MuscleRelations(
        agonists: Muscles.rectusAbdominis,
        synergists: [Muscles.rectusAbdominis, Muscles.obliquusExternusAbdominis, Muscles.obliquusInternusAbdominis, Muscles.transversusAbdominis],
        antagonists: [Muscles.erectorSpinae],
        mainGroup: [DiscreteMuscleGroup.abs]
    ),
    MuscleRelations(
        agonists: Muscles.rotatores,
        synergists: [Muscles.multifidus, Muscles.erectorSpinae],
        antagonists: [Muscles.rectusAbdominis],
        mainGroup: [DiscreteMuscleGroup.lowerBack]
    ),

    // Forearm flexors/extensors & wrist movers
    MuscleRelations(
        agonists: Muscles.flexorCarpiRadialis,
        synergists: [Muscles.palmarisLongus, Muscles.flexorCarpiUlnaris],
        antagonists: [Muscles.extensorCarpiRadialisLongus, Muscles.extensorCarpiUlnaris],
        mainGroup: [DiscreteMuscleGroup.forearms]
    ),
    MuscleRelations(
        agonists: Muscles.flexorCarpiUlnaris,
        synergists: [Muscles.palmarisLongus, Muscles.flexorCarpiRadialis],
        antagonists: [Muscles.extensorCarpiUlnaris, Muscles.extensorCarpiRadialisLongus],
        mainGroup: [DiscreteMuscleGroup.forearms]
    ),
    MuscleRelations(
        agonists: Muscles.flexorDigitorumSuperficialis,
        synergists: [Muscles.flexorDigitorumProfundus],
        antagonists: [Muscles.extensorDigitorum],
        mainGroup: [DiscreteMuscleGroup.forearms]
    ),
    MuscleRelations(
        agonists: Muscles.flexorDigitorumProfundus,
        synergists: [Muscles.flexorDigitorumSuperficialis],
        antagonists: [Muscles.extensorDigitorum],
        mainGroup: [DiscreteMuscleGroup.forearms]
    ),
    MuscleRelations(
        agonists: Muscles.extensorCarpiRadialisLongus,
        synergists: [Muscles.extensorDigitorum],
        antagonists: [Muscles.flexorCarpiRadialis],
        mainGroup: [DiscreteMuscleGroup.forearms]
    ),
    MuscleRelations(
        agonists: Muscles.extensorCarpiUlnaris,
        synergists: [Muscles.extensorDigitorum],
        antagonists: [Muscles.flexorCarpiUlnaris],
        mainGroup: [DiscreteMuscleGroup.forearms]
    ),
    MuscleRelations(
        agonists: Muscles.extensorDigitorum,
        synergists: [Muscles.extensorCarpiRadialisLongus, Muscles.extensorCarpiUlnaris],
        antagonists: [Muscles.flexorDigitorumSuperficialis, Muscles.flexorDigitorumProfundus],
        mainGroup: [DiscreteMuscleGroup.forearms]
    ),
    MuscleRelations(
        agonists: Muscles.flexorPollicisLongus,
        synergists: [Muscles.flexorDigitorumProfundus],
        antagonists: [Muscles.extensorPollicisLongus],
        mainGroup: [DiscreteMuscleGroup.forearms]
    ),
    MuscleRelations(
        agonists: Muscles.extensorPollicisLongus,
        synergists: [Muscles.extensorDigitorum],
        antagonists: [Muscles.flexorPollicisLongus],
        mainGroup: [DiscreteMuscleGroup.forearms]
    ),
    MuscleRelations(
        agonists: Muscles.pronatorTeres,
        synergists: [Muscles.flexorCarpiRadialis],
        antagonists: [Muscles.supinator],
        mainGroup: [DiscreteMuscleGroup.forearms]
    ),
    MuscleRelations(
        agonists: Muscles.supinator,
        synergists: [Muscles.extensorCarpiRadialisLongus],
        antagonists: [Muscles.pronatorTeres],
        mainGroup: [DiscreteMuscleGroup.forearms]
    ),
    MuscleRelations(
        agonists: Muscles.palmarisLongus,
        synergists: [Muscles.flexorCarpiRadialis, Muscles.flexorCarpiUlnaris],
        antagonists: [Muscles.extensorCarpiRadialisLongus, Muscles.extensorCarpiUlnaris],
        mainGroup: [DiscreteMuscleGroup.forearms]
    )
]

