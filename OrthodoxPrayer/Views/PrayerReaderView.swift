import SwiftUI

// Новий екран (View) для читання молитов
struct PrayerReaderView: View {
    let fileName: String
    let title: String
    
    @AppStorage("fontSize") private var fontSize: Double = 18.0
    @State private var prayers: [PrayerItem] = []
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        // Текст молитов з LazyVStack для оптимізації
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 24) {
                ForEach(prayers) { prayer in
                    PrayerSection(
                        title: prayer.title,
                        text: applyPlaceholders(prayer.text),
                        fontSize: fontSize
                    )
                }
            }
            .padding()
        }
        .background(Color(UIColor.systemGroupedBackground))
        .navigationTitle(title)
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
            ToolbarItemGroup(placement: .topBarTrailing) {
                Button {
                    if fontSize > 14 { fontSize -= 1 }
                } label: {
                    Text("A")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(fontSize <= 14 ? .tertiary : .primary)
                }
                .disabled(fontSize <= 14)
                
                Button {
                    if fontSize < 36 { fontSize += 1 }
                } label: {
                    Text("A")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundStyle(fontSize >= 36 ? .tertiary : .primary)
                }
                .disabled(fontSize >= 36)
            }
        }
        .onAppear(perform: loadPrayers)
    }
    
    // Заміна плейсхолдерів на імена користувача
    private func applyPlaceholders(_ text: String) -> String {
        let placeholders: [(key: String, storageKey: String, fallback: String)] = [
            ("{{spiritual_father}}", "spiritualFather", "(ім\u{2019}я)"),
            ("{{parents}}", "parents", "(імена)"),
            ("{{relatives}}", "relatives", "(імена)"),
            ("{{deceased_relatives}}", "deceasedRelatives", "(імена батьків та родичів)"),
            ("{{sick_person}}", "sickPerson", "(ім\u{2019}я)")
        ]
        
        var result = text
        for placeholder in placeholders {
            let value = UserDefaults.standard.string(forKey: placeholder.storageKey) ?? ""
            let replacement = value.isEmpty ? placeholder.fallback : value
            result = result.replacingOccurrences(of: placeholder.key, with: replacement)
        }
        return result
    }
    
    // Функція для завантаження молитов з JSON
    private func loadPrayers() {
        guard let url = Bundle.main.url(forResource: fileName, withExtension: "json") else {
            print("Не знайдено файл \(fileName).json")
            return
        }
        
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            prayers = try decoder.decode([PrayerItem].self, from: data)
        } catch {
            print("Помилка декодування \(fileName).json: \(error)")
        }
    }
}

// Компонент для відображення однієї молитви
struct PrayerSection: View {
    let title: String
    let text: String
    let fontSize: Double
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: max(12, fontSize - 2), weight: .semibold))
                .foregroundColor(.secondary)
            
            Text(text)
                .font(.system(size: fontSize))
                .lineSpacing(6)
        }
    }
}
