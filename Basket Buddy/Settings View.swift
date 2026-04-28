//
//  Settings View.swift
//  Basket Buddy
//
//  Created by Guelos, Rwyn on 2026-04-28.
//

import SwiftUI

struct Settings_View: View {

    @Binding var selectedTheme: String
    @Binding var background: Color

    @State private var notificationsOn = true

    @Environment(\.dismiss) var dismiss

    var body: some View {

        ZStack {
            background.ignoresSafeArea()

            NavigationStack {

                Form {

                    Section(header: Text("Notifications")) {
                        Toggle("Enable Notifications", isOn: $notificationsOn)
                    }

                    Section(header: Text("Appearance")) {

                        Picker("Theme", selection: $selectedTheme) {

                            ForEach(Theme_Background.colors.keys.sorted(), id: \.self) { key in
                                Text(key)
                            }
                        }
                        .pickerStyle(.menu)

                        .onChange(of: selectedTheme) { value in
                            withAnimation(.easeInOut) {
                                background = Theme_Background.colors[value] ?? .white
                            }
                        }
                    }
                }

                .navigationTitle("Settings")

                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Done") {
                            dismiss()
                        }
                        .foregroundColor(.blue)
                    }
                }

                .onAppear {
                    background = Theme_Background.colors[selectedTheme] ?? .white
                }
            }
        }
    }
}
