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

    static func fromUserDefaults(_ defaults: UserDefaults = .standard, sickPersonOverride: String? = nil) -> PrayerTextFormatter {
        let placeholders: [(key: String, storageKey: String, fallback: String)] = [
            ("{{spiritual_father}}", AppStorageKeys.spiritualFather, "(ім'я)"),
            ("{{parents}}", AppStorageKeys.parents, "(імена)"),
            ("{{relatives}}", AppStorageKeys.relatives, "(імена)"),
            ("{{deceased_relatives}}", AppStorageKeys.deceasedRelatives, "(імена батьків та родичів)"),
            ("{{patron_saint}}", AppStorageKeys.patronSaint, "(ім'я святого)")
        ]

        var replacements: [String: String] = [:]
        for placeholder in placeholders {
            let value = defaults.string(forKey: placeholder.storageKey) ?? ""
            replacements[placeholder.key] = value.isEmpty ? placeholder.fallback : value
        }
        
        // Логіка для імені хворого: "Кого, Кому"
        // Використовуємо переданий рядок, оскільки тепер у defaults зберігаються всі хворі через "|"
        let sickPersonRaw = sickPersonOverride ?? ""
        let sickPersonParts = sickPersonRaw.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) }
        
        if sickPersonParts.count >= 2 {
            // Наприклад: "Сергія, Сергію"
            replacements["{{sick_person_genitive}}"] = sickPersonParts[0]
            replacements["{{sick_person_dative}}"] = sickPersonParts[1]
        } else if sickPersonParts.count == 1 && !sickPersonParts[0].isEmpty {
            // Якщо користувач ввів лише одне слово, підставимо його всюди
            replacements["{{sick_person_genitive}}"] = sickPersonParts[0]
            replacements["{{sick_person_dative}}"] = sickPersonParts[0]
        } else {
            // Якщо пусто
            replacements["{{sick_person_genitive}}"] = "(ім'я)"
            replacements["{{sick_person_dative}}"] = "(ім'я)"
        }

        return PrayerTextFormatter(replacements: replacements)
    }
}
