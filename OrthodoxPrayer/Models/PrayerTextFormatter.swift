import Foundation

struct PrayerTextFormatter {
    private let replacements: [String: String]

    init(replacements: [String: String]) {
        self.replacements = replacements
    }

    func format(_ text: String) -> String {
        var result = text
        for (placeholder, value) in replacements {
            result = result.replacingOccurrences(of: placeholder, with: value)
        }
        return result
    }

    static func fromUserDefaults(_ defaults: UserDefaults = .standard) -> PrayerTextFormatter {
        let placeholders: [(key: String, storageKey: String, fallback: String)] = [
            ("{{spiritual_father}}", AppStorageKeys.spiritualFather, "(ім'я)"),
            ("{{parents}}", AppStorageKeys.parents, "(імена)"),
            ("{{relatives}}", AppStorageKeys.relatives, "(імена)"),
            ("{{deceased_relatives}}", AppStorageKeys.deceasedRelatives, "(імена батьків та родичів)"),
            ("{{sick_person}}", AppStorageKeys.sickPerson, "(ім'я)")
        ]

        var replacements: [String: String] = [:]
        for placeholder in placeholders {
            let value = defaults.string(forKey: placeholder.storageKey) ?? ""
            replacements[placeholder.key] = value.isEmpty ? placeholder.fallback : value
        }

        return PrayerTextFormatter(replacements: replacements)
    }
}
