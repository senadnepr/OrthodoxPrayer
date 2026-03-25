import Foundation

// Модель для зберігання даних про молитву
struct PrayerItem: Identifiable, Decodable {
    let id: String
    let title: String
    let text: String
}
