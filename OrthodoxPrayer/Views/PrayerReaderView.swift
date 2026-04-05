import SwiftUI

// Новий екран (View) для читання молитов
struct PrayerReaderView: View {
    let fileName: String
    let title: String
    
    @AppStorage(AppStorageKeys.fontSize) private var fontSize: Double = 18.0
    @State private var prayers: [PrayerItem] = []
    @State private var loadState: LoadState = .idle
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        Group {
            switch loadState {
            case .idle, .loading:
                ProgressView("Завантаження...")
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            case .loaded:
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 24) {
                        ForEach(prayers) { prayer in
                            PrayerSection(
                                title: prayer.title,
                                text: prayer.text,
                                fontSize: fontSize
                            )
                        }
                    }
                    .padding()
                }
            case .failed(let message):
                ContentUnavailableView {
                    Label("Не вдалося завантажити молитви", systemImage: "exclamationmark.triangle")
                } description: {
                    Text(message)
                } actions: {
                    Button("Спробувати ще раз") {
                        Task { await loadPrayers() }
                    }
                }
            }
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
        .task(id: fileName) {
            await loadPrayers()
        }
        .enableSwipeBackGesture()
    }

    // Функція для завантаження молитов з JSON
    @MainActor
    private func loadPrayers() async {
        loadState = .loading

        guard let url = Bundle.main.url(forResource: fileName, withExtension: "json") else {
            loadState = .failed("Не знайдено файл \(fileName).json")
            return
        }

        do {
            let loadedPrayers = try await Task.detached(priority: .userInitiated) { [fileName] () throws -> [PrayerItem] in
                let data = try Data(contentsOf: url)
                let decoder = JSONDecoder()
                let baseItems = try decoder.decode([PrayerItem].self, from: data)
                
                if fileName == "SickPrayers" {
                    let sickPersonRaw = UserDefaults.standard.string(forKey: AppStorageKeys.sickPerson) ?? ""
                    let parts = sickPersonRaw.split(separator: "|", omittingEmptySubsequences: true).map(String.init)
                    let sickPersons = parts.isEmpty ? [""] : parts
                    
                    var duplicatedPrayers: [PrayerItem] = []
                    for (index, personRaw) in sickPersons.enumerated() {
                        let formatter = PrayerTextFormatter.fromUserDefaults(sickPersonOverride: personRaw)
                        for prayer in baseItems {
                            let formattedText = formatter.format(prayer.text)
                            let item = PrayerItem(
                                id: "\(prayer.id)_person_\(index)",
                                title: prayer.title,
                                text: formattedText
                            )
                            duplicatedPrayers.append(item)
                        }
                    }
                    return duplicatedPrayers
                } else {
                    let formatter = PrayerTextFormatter.fromUserDefaults()
                    return baseItems.map { prayer in
                        PrayerItem(
                            id: prayer.id,
                            title: prayer.title,
                            text: formatter.format(prayer.text)
                        )
                    }
                }
            }.value

            prayers = loadedPrayers
            loadState = .loaded
        } catch {
            loadState = .failed("Помилка декодування \(fileName).json: \(error.localizedDescription)")
        }
    }
}

private enum LoadState: Equatable {
    case idle
    case loading
    case loaded
    case failed(String)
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
