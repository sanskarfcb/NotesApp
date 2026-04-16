import SwiftUI

struct AddNewNotes: View {
    
    @State private var title: String = ""
    @State private var description: String = ""
    
    @Environment(\.dismiss) var dismiss
    
    var onSave: (String, String) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            
            TextField("Enter title", text: $title)
                .textFieldStyle(.roundedBorder)
            
            TextField("Enter description", text: $description)
                .textFieldStyle(.roundedBorder)
            
            Button("Save") {
                onSave(title, description)
                dismiss()
            }
                        
            .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
        }
        .padding()
        .navigationTitle("Add Note")
    }
}
