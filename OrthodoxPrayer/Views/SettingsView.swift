import SwiftUI

// Екран налаштувань для введення імен
struct SettingsView: View {
    @AppStorage(AppStorageKeys.spiritualFather) private var spiritualFather: String = ""
    @AppStorage(AppStorageKeys.parents) private var parents: String = ""
    @AppStorage(AppStorageKeys.relatives) private var relatives: String = ""
    @AppStorage(AppStorageKeys.deceasedRelatives) private var deceasedRelatives: String = ""
    @AppStorage(AppStorageKeys.sickPerson) private var sickPerson: String = ""
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        Form {
            Section(header: Text("Пом\u{2019}янник: Про живих")) {
                TextField("Духовний отець", text: $spiritualFather)
                TextField("Батьки", text: $parents)
                TextField("Родичі", text: $relatives)
            }
            
            Section(header: Text("Пом\u{2019}янник: Про померлих")) {
                TextField("Імена батьків та родичів", text: $deceasedRelatives)
            }
            
            Section(header: Text("Молитви за хворих")) {
                TextField("Ім\u{2019}я хворого", text: $sickPerson)
            }
            
            if !spiritualFather.isEmpty || !parents.isEmpty || !relatives.isEmpty || !deceasedRelatives.isEmpty || !sickPerson.isEmpty {
                Section {
                    Button(role: .destructive) {
                        spiritualFather = ""
                        parents = ""
                        relatives = ""
                        deceasedRelatives = ""
                        sickPerson = ""
                    } label: {
                        HStack {
                            Spacer()
                            Text("Очистити все")
                            Spacer()
                        }
                    }
                }
            }
        }
        .navigationTitle("Налаштування")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.backward")
                        .fontWeight(.semibold)
                }
            }
        }
        .enableSwipeBackGesture()
    }
}
