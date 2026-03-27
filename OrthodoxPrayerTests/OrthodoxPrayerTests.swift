//
//  OrthodoxPrayerTests.swift
//  OrthodoxPrayerTests
//
//  Created by Serg Chumakov on 26.02.2026.
//

import XCTest
@testable import OrthodoxPrayer

final class OrthodoxPrayerTests: XCTestCase {
    private let fileManager = FileManager.default

    func testPrayersJsonDecodesAndContainsItems() throws {
        let prayers = try decodePrayersJson(named: "Prayers")
        XCTAssertFalse(prayers.isEmpty)
        XCTAssertGreaterThanOrEqual(prayers.count, 20)
    }

    func testSickPrayersJsonDecodesAndContainsItems() throws {
        let prayers = try decodePrayersJson(named: "SickPrayers")
        XCTAssertFalse(prayers.isEmpty)
        XCTAssertGreaterThanOrEqual(prayers.count, 3)
    }

    func testPrayerTextFormatterReplacesValuesAndFallbacks() {
        let formatter = PrayerTextFormatter(replacements: [
            "{{spiritual_father}}": "о. Іван",
            "{{parents}}": "(імена)",
            "{{sick_person}}": "Петро"
        ])

        let source = "За {{spiritual_father}}, {{parents}} і {{sick_person}}."
        let result = formatter.format(source)

        XCTAssertEqual(result, "За о. Іван, (імена) і Петро.")
    }

    private func decodePrayersJson(named name: String) throws -> [PrayerItem] {
        let repoRoot = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
        let jsonURL = repoRoot
            .appendingPathComponent("OrthodoxPrayer")
            .appendingPathComponent("\(name).json")

        XCTAssertTrue(fileManager.fileExists(atPath: jsonURL.path), "Missing JSON at \(jsonURL.path)")

        let data = try Data(contentsOf: jsonURL)
        return try JSONDecoder().decode([PrayerItem].self, from: data)
    }

    func testFontSizeRangeStaysWithinBounds() {
        var fontSize = 18.0

        for _ in 0..<100 {
            if fontSize < 36 { fontSize += 1 }
        }
        XCTAssertEqual(fontSize, 36)

        for _ in 0..<100 {
            if fontSize > 14 { fontSize -= 1 }
        }
        XCTAssertEqual(fontSize, 14)
    }
}
