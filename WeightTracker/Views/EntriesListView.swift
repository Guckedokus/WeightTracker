import SwiftUI

struct EntriesListView: View {
    let entries: [ExerciseEntry]
    let listType: TrainingListType
    
    var filtered: [ExerciseEntry] {
        entries
            .filter { $0.listType == listType }
            .sorted { $0.date > $1.date }
    }
    
    var body: some View {
        NavigationStack {
            List(filtered) { entry in
                VStack(alignment: .leading, spacing: 4) {
                    Text(entry.exerciseName)
                        .font(.headline)
                    
                    Text("\(entry.weight, specifier: "%.1f") kg")
                        .font(.subheadline)
                    
                    Text(entry.date.formatted(date: .numeric, time: .omitted))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle(listType.rawValue)
        }
    }
}

#Preview {
    EntriesListView(entries: [], listType: .list1)
}
