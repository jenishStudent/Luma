//
//  SettingsView.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) var dismiss
    @AppStorage("notifications_enabled") private var notificationsEnabled = true
    @AppStorage("location_enabled") private var locationEnabled = true
    @AppStorage("dark_mode") private var darkModeEnabled = false

    var body: some View {
        NavigationStack {
            List {
                Section("Preferences") {
                    Toggle("Push Notifications", isOn: $notificationsEnabled)
                    Toggle("Location Services", isOn: $locationEnabled)
                    Toggle("Dark Mode", isOn: $darkModeEnabled)
                }

                Section("Privacy") {
                    NavigationLink("Privacy Policy") {
                        Text("Privacy Policy Content")
                    }
                    NavigationLink("Terms of Service") {
                        Text("Terms of Service Content")
                    }
                }

                Section("Account") {
                    Button("Log Out") {
                        HapticManager.shared.lightImpact()
                    }
                    .foregroundColor(.red)

                    Button("Delete Account") {
                        HapticManager.shared.warning()
                    }
                    .foregroundColor(.red)
                }

                Section {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    SettingsView()
}
