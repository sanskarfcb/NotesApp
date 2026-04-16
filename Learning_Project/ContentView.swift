import SwiftUI


struct Note: Identifiable {
    let id = UUID()
    var title: String
    var description: String
    var isChecked: Bool = false
    
}
    
    struct ContentView: View {
        
        @State private var notes: [Note] = []
        
        var body: some View {
            NavigationStack {
                ZStack {
                    
                    VStack {
                        if notes.isEmpty {
                            Spacer()
                            Text("No Notes Yet")
                                .foregroundColor(.secondary)
                            Spacer()
                        } else {
                            List {
                                
                                ForEach($notes) { $note in
                                    HStack {
                                        
                                        Button {
                                            note.isChecked.toggle()
                                        } label: {
                                            Image(systemName: note.isChecked ? "checkmark.square.fill" : "square")
                                                .foregroundColor(note.isChecked ? .blue : .gray)
                                                .font(.title2)
                                        }
                                        .buttonStyle(.plain)
                                        
                                        VStack(alignment: .leading) {
                                            Text(note.title)
                                                .font(.headline)
                                            if !note.description.isEmpty {
                                                Text(note.description)
                                                    .font(.subheadline)
                                                    .foregroundColor(.secondary)
                                            }
                                        }
                                    }
                                }.onDelete{
                                    IndexSet in notes.remove(atOffsets: IndexSet)
                                }
                            }
                        }
                    }
                    
                    VStack {
                        Spacer()
                        HStack {
                            Spacer()
                            NavigationLink(
                                destination: AddNewNotes { title, description in
                                    
                                    notes.append(Note(title: title, description: description))
                                }
                            ) {
                                Image(systemName: "plus")
                                    .font(.title)
                                    .foregroundColor(.white)
                                    .padding()
                                    .background(Circle().fill(Color.blue))
                            }
                            .padding()
                        }
                    }
                }
                .navigationTitle("My Notes")
                .navigationBarTitleDisplayMode(.large)
            }
        }
    }
#Preview {
    ContentView()
}
