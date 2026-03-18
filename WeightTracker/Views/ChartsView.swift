import SwiftUI
import Charts

struct ChartsView: View {
    let entries: [ExerciseEntry]
    
    var body: some View {
        NavigationStack {
            Chart {
                ForEach(entries) { entry in
                    LineMark(
                        x: .value("Datum", entry.date),
                        y: .value("Gewicht", entry.weight)
                    )
                    .foregroundStyle(by: .value("Liste", entry.listType.rawValue))
                }
            }
            .padding()
            .navigationTitle("Verlauf")
        }
    }
}

#Preview {
    ChartsView(entries: [])
}