import SwiftUI

// Екран налаштувань для введення імен
struct SettingsView: View {
    @AppStorage(AppStorageKeys.spiritualFather) private var spiritualFather: String = ""
    @AppStorage(AppStorageKeys.parents) private var parents: String = ""
    @AppStorage(AppStorageKeys.relatives) private var relatives: String = ""
    @AppStorage(AppStorageKeys.deceasedRelatives) private var deceasedRelatives: String = ""
    @AppStorage(AppStorageKeys.sickPerson) private var sickPerson: String = ""
    @AppStorage(AppStorageKeys.patronSaint) private var patronSaint: String = ""
    @Environment(\.dismiss) private var dismiss
    
    @State private var localSickPersons: [String] = []
    
    var body: some View {
        Form {
            Section(header: Text("Особисті молитви")) {
                TextField("Ваш святий покровитель (кому?)", text: $patronSaint)
            }
            
            Section(
                header: Text("Пом\u{2019}янник: Про живих"),
                footer: Text("Імена підставлятимуться в текст молитви. Змінюйте закінчення імені відповідно до молитви (напр. \"отця Іоана\", \"батьків Івана та Марію\").")
            ) {
                TextField("Духовний отець (кого?)", text: $spiritualFather)
                TextField("Батьки (кого?)", text: $parents)
                TextField("Родичі (кого?)", text: $relatives)
            }
            
            Section(header: Text("Пом\u{2019}янник: Про померлих")) {
                TextField("Імена спочилих (кого?)", text: $deceasedRelatives)
            }
            
            Section(header: Text("Молитви за хворих")) {
                ForEach($localSickPersons.indices, id: \.self) { index in
                    HStack {
                        TextField("Кого?, Кому? (напр. Івана, Івану)", text: $localSickPersons[index])
                            .onChange(of: localSickPersons[index]) { _ in saveSickPersons() }
                        
                        Button {
                            localSickPersons.remove(at: index)
                            saveSickPersons()
                            if localSickPersons.isEmpty {
                                localSickPersons.append("")
                            }
                        } label: {
                            Image(systemName: "minus.circle.fill")
                                .foregroundColor(.red)
                        }
                    }
                }
                
                Button {
                    localSickPersons.append("")
                } label: {
                    HStack {
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(.green)
                        Text("Додати хворого")
                    }
                }
            }
            
            if !patronSaint.isEmpty || !spiritualFather.isEmpty || !parents.isEmpty || !relatives.isEmpty || !deceasedRelatives.isEmpty || !sickPerson.isEmpty {
                Section {
                    Button(role: .destructive) {
                        patronSaint = ""
                        spiritualFather = ""
                        parents = ""
                        relatives = ""
                        deceasedRelatives = ""
                        sickPerson = ""
                        localSickPersons = [""]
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
        .onAppear {
            let parts = sickPerson.split(separator: "|", omittingEmptySubsequences: true).map(String.init)
            localSickPersons = parts.isEmpty ? [""] : parts
        }
        .enableSwipeBackGesture()
    }
    
    private func saveSickPersons() {
        sickPerson = localSickPersons.filter { !$0.trimmingCharacters(in: .whitespaces).isEmpty }.joined(separator: "|")
    }
}
