import SwiftUI

struct MainView: View {
    @State private var entries: [ExerciseEntry] = []
    
    var body: some View {
        TabView {
            NavigationStack {
                AddEntryView(entries: $entries)
            }
            .tabItem {
                Label("Eintragen", systemImage: "square.and.pencil")
            }
            
            EntriesListView(entries: entries, listType: .list1)
                .tabItem {
                    Label("Menstruation", systemImage: "list.bullet")
                }
            
            EntriesListView(entries: entries, listType: .list2)
                .tabItem {
                    Label("Follikelphase", systemImage: "list.bullet")
                }
            
            EntriesListView(entries: entries, listType: .list3)
                .tabItem {
                    Label("Ovulation", systemImage: "list.bullet")
                }
            
            EntriesListView(entries: entries, listType: .list4)
                .tabItem {
                    Label("Lutealphase", systemImage: "list.bullet")
                }
            
            ChartsView(entries: entries)
                .tabItem {
                    Label("Grafik", systemImage: "chart.line.uptrend.xyaxis")
                }
        }
    }
}

#Preview {
    MainView()
}
