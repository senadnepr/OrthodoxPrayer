# OrthodoxPrayer — Опис проєкту

> Православний молитовник для iOS, побудований на **SwiftUI** (iOS 17+).
> Створений **Serg Chumakov**, дата старту — **26 лютого 2026**.

---

## Структура файлів

```
OrthodoxPrayer/
├── OrthodoxPrayer.xcodeproj/       # Xcode-проєкт
├── OrthodoxPrayer/                 # Основний таргет
│   ├── OrthodoxPrayerApp.swift     # Точка входу (@main)
│   ├── ContentView.swift           # Головне меню + PrayerReaderView + PrayerSection
│   ├── Prayers.json                # Ранкове правило — 22 молитви (~28 KB)
│   ├── SickPrayers.json            # Молитви за хворих — 3 молитви (~2.5 KB)
│   ├── Assets.xcassets/            # AccentColor + AppIcon (поки порожній)
│   └── Preview Content/
├── OrthodoxPrayerTests/            # Unit-тести (шаблонні, без логіки)
├── OrthodoxPrayerUITests/          # UI-тести (шаблонні)
└── walkthrough.md                  # Журнал прогресу
```

---

## Архітектура

### Точка входу
- [OrthodoxPrayerApp.swift](file:///Users/sergchumakov/iOs_app/OrthodoxPrayer/OrthodoxPrayer/OrthodoxPrayerApp.swift) — стандартний `@main App`, рендерить `ContentView`.

### Моделі
- **`PrayerItem`** — `Identifiable, Decodable` (поля: `id: String`, `title: String`, `text: String`). Використовується для десеріалізації JSON-файлів.
- **`AppTheme`** — enum (`system`, `light`, `dark`) для перемикання теми через `@AppStorage`.

### Views (усе в `ContentView.swift`)

| View | Призначення |
|---|---|
| **`ContentView`** | Головний екран з `NavigationStack` + `List`. Два `NavigationLink` до `PrayerReaderView` для ранкових молитов і молитов за хворих. Тулбар із меню для зміни теми. |
| **`PrayerReaderView`** | Параметризований екран читання — отримує `fileName` та `title`. Завантажує JSON з `Bundle.main`, рендерить `LazyVStack` із `PrayerSection`. Кнопки `+`/`-` для розміру шрифту (14…36), що зберігається в `@AppStorage("fontSize")`. |
| **`PrayerSection`** | Компонент однієї молитви: заголовок (сірий, менший) + текст (основний розмір, `lineSpacing: 6`). |

### Збереження стану
- `@AppStorage("fontSize")` — розмір шрифту (за замовчуванням `18`)
- `@AppStorage("appTheme")` — обрана тема

---

## Дані (JSON)

### `Prayers.json` — Ранкове молитовне правило
22 елементи — повне ранкове правило ПЦУ:
1. Молитовний початок → Молитва передпочаткова
2. Молитва до Святого Духа → Трисвяте → До Пресвятої Трійці → Отче наш
3. Тропарі Троїчні → Поклоніння → Псалом 50 → Символ Віри
4. Молитви 1–4 (Макарія Великого)
5. Молитви 5–6 (Василія Великого)
6. Молитви 7 і 10 (до Богородиці), 8 (до Господа), 9 (до Ангела-Охоронителя)
7. Тропарі за живих/померлих, Пом'янники, Завершення

### `SickPrayers.json` — Молитви за хворих
3 елементи: Тропар (глас 4), Кондак (глас 2), Молитва за хворих.

---

## Функціонал

- ☀️ **Ранкові молитви** — повний текст українською
- 🏥 **Молитви за хворих** — Тропар, Кондак і молитва
- 🔤 **Налаштування розміру шрифту** — кнопки `+`/`-`, збереження між сесіями
- 🌗 **Перемикання теми** — Системна / Світла / Темна
- 📖 **Зручне читання** — `LazyVStack`, м'який фон (`systemGroupedBackground`), приємна типографіка

---

## Стилізація

- Фон читання: `UIColor.systemGroupedBackground` (м'який сірий у dark-моді)
- Заголовки молитов: `.secondary`, розмір `fontSize - 2`, `semibold`
- Тіло молитви: `fontSize`, `lineSpacing: 6`
- Іконки в меню: `sun.max.fill` (помаранчевий), `cross.case.fill` (червоний)

---

## Можливі напрямки розвитку

| Ідея | Деталі |
|---|---|
| 🌙 Вечірні молитви | Новий JSON, новий `NavigationLink` |
| 📌 Закладки / прогрес читання | `ScrollViewReader` + `@AppStorage` |
| 🔔 Нагадування | `UNUserNotificationCenter` |
| 🔊 Аудіо-супровід | `AVFoundation` |
| 🎨 Кастомна іконка | Замінити порожній `AppIcon.appiconset` |
| 📅 Календар свят | Інтеграція з православним календарем |
| 🧪 Реальні тести | Покрити `loadPrayers()` + JSON-валідацію |
| 📦 Рефакторинг | Винести моделі та Views в окремі файли |
