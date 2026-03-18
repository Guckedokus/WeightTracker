import Foundation

struct ExerciseEntry: Identifiable {
    let id = UUID()
    let date: Date
    let exerciseName: String
    let weight: Double
    let listType: TrainingListType
}

enum TrainingListType: String, CaseIterable, Identifiable {
    case list1 = "Menstruation"
    case list2 = "Follikelphase"
    case list3 = "Ovulation"
    case list4 = "Lutealphase"
    
    var id: String { rawValue }
}
