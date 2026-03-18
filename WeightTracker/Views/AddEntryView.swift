import SwiftUI

struct AddEntryView: View {
    @Binding var entries: [ExerciseEntry]
    
    @State private var exerciseName: String = ""
    @State private var weight: String = ""
    @State private var selectedList: TrainingListType = .list1
    
    var body: some View {
        VStack(spacing: 20) {
            TextField("Übung", text: $exerciseName)
                .textFieldStyle(.roundedBorder)
            
            TextField("Gewicht in kg", text: $weight)
                .keyboardType(.decimalPad)
                .textFieldStyle(.roundedBorder)
            
            Picker("Liste", selection: $selectedList) {
                ForEach(TrainingListType.allCases) { list in
                    Text(list.rawValue).tag(list)
                }
            }
            .pickerStyle(.segmented)
            
            Button("Eintragen") {
                let formattedWeight = weight.replacingOccurrences(of: ",", with: ".")
                
                if let w = Double(formattedWeight), !exerciseName.isEmpty {
                    let newEntry = ExerciseEntry(
                        date: Date(),
                        exerciseName: exerciseName,
                        weight: w,
                        listType: selectedList
                    )
                    
                    entries.append(newEntry)
                    exerciseName = ""
                    weight = ""
                    selectedList = .list1
                }
            }
            .buttonStyle(.borderedProminent)
            
            Spacer()
        }
        .padding()
        .navigationTitle("Neuer Eintrag")
    }
}

#Preview {
    NavigationStack {
        AddEntryView(entries: .constant([]))
    }
}
