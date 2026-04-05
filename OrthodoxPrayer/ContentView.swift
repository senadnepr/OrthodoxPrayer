//
//  ContentView.swift
//  OrthodoxPrayer
//
//  Created by Serg Chumakov on 26.02.2026.
//

import SwiftUI

struct ContentView: View {
    @AppStorage(AppStorageKeys.appTheme) private var appTheme: AppTheme = .system
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    NavigationLink(destination: PrayerReaderView(fileName: "Prayers", title: "Ранкові молитви")) {
                        HStack {
                            Image(systemName: "book.closed.fill")
                                .foregroundColor(.brown)
                                .frame(width: 32)
                            Text("Ранкові молитви")
                                .font(.headline)
                        }
                        .padding(.vertical, 8)
                    }
                    
                    NavigationLink(destination: PrayerReaderView(fileName: "SickPrayers", title: "Молитви за хворих")) {
                        HStack {
                            Image(systemName: "book.closed.fill")
                                .foregroundColor(.brown)
                                .frame(width: 32)
                            Text("Молитви за хворих")
                                .font(.headline)
                        }
                        .padding(.vertical, 8)
                    }
                    
                    NavigationLink(destination: PrayerReaderView(fileName: "EveningPrayers", title: "Вечірні молитви")) {
                        HStack {
                            Image(systemName: "book.closed.fill")
                                .foregroundColor(.brown)
                                .frame(width: 32)
                            Text("Вечірні молитви")
                                .font(.headline)
                        }
                        .padding(.vertical, 8)
                    }
                }
                
                Section {
                    NavigationLink(destination: SettingsView()) {
                        HStack {
                            Image(systemName: "gearshape")
                                .foregroundColor(.gray)
                                .frame(width: 32)
                            Text("Налаштування")
                                .font(.headline)
                        }
                        .padding(.vertical, 8)
                    }
                }
            }
            .navigationTitle("Молитовник")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Picker("Тема", selection: $appTheme) {
                            ForEach(AppTheme.allCases) { theme in
                                Text(theme.rawValue).tag(theme)
                            }
                        }
                    } label: {
                        Image(systemName: "circle.lefthalf.filled")
                    }
                }
            }
        }
        .preferredColorScheme(appTheme.colorScheme)
    }
}

#Preview {
    ContentView()
}
