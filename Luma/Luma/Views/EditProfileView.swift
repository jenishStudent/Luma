//
//  EditProfileView.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI

struct EditProfileView: View {
    @Environment(\.dismiss) var dismiss
    @State private var name: String
    @State private var username: String
    @State private var bio: String
    @State private var selectedInterests: Set<String>
    @State private var showInterestPicker = false

    let user: User

    let availableInterests = [
        "Food & Dining", "Nightlife", "Coffee", "Music", "Art",
        "Sports", "Fitness", "Nature", "Culture", "Events",
        "Shopping", "Theater", "Photography", "Travel", "Tech"
    ]

    init(user: User) {
        self.user = user
        _name = State(initialValue: user.name)
        _username = State(initialValue: user.username)
        _bio = State(initialValue: user.bio)
        _selectedInterests = State(initialValue: Set(user.interests))
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    profileImageSection

                    VStack(spacing: 16) {
                        FormField(
                            title: "Name",
                            text: $name,
                            placeholder: "Enter your name"
                        )

                        FormField(
                            title: "Username",
                            text: $username,
                            placeholder: "Enter username",
                            prefix: "@"
                        )

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Bio")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.secondary)

                            TextEditor(text: $bio)
                                .frame(height: 100)
                                .padding(12)
                                .background(Color(.systemGray6))
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color(.systemGray4), lineWidth: 1)
                                )
                        }
                    }
                    .padding(.horizontal, 20)

                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Interests")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(.primary)

                            Spacer()

                            Button(action: {
                                HapticManager.shared.selection()
                                showInterestPicker = true
                            }) {
                                Text("Edit")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(.blue)
                            }
                        }
                        .padding(.horizontal, 20)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                ForEach(Array(selectedInterests).sorted(), id: \.self) { interest in
                                    HStack(spacing: 6) {
                                        Text(interest)
                                            .font(.system(size: 13, weight: .medium))

                                        Button(action: {
                                            HapticManager.shared.lightImpact()
                                            withAnimation {
                                                selectedInterests.remove(interest)
                                            }
                                        }) {
                                            Image(systemName: "xmark.circle.fill")
                                                .font(.system(size: 14))
                                                .foregroundColor(.white.opacity(0.7))
                                        }
                                    }
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 8)
                                    .background(
                                        LinearGradient(
                                            colors: [.purple, .pink],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .cornerRadius(20)
                                }
                            }
                            .padding(.horizontal, 20)
                        }
                    }
                }
                .padding(.vertical, 20)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        HapticManager.shared.lightImpact()
                        dismiss()
                    }
                    .foregroundColor(.primary)
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        HapticManager.shared.mediumImpact()
                        // Save changes
                        dismiss()
                    }
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.blue)
                }
            }
            .sheet(isPresented: $showInterestPicker) {
                InterestPickerView(selectedInterests: $selectedInterests, availableInterests: availableInterests)
            }
        }
    }

    private var profileImageSection: some View {
        VStack(spacing: 12) {
            ZStack(alignment: .bottomTrailing) {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [.purple, .pink, .orange],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 120, height: 120)

                    Image(systemName: user.profileImage)
                        .font(.system(size: 50))
                        .foregroundColor(.white)
                }

                Button(action: {
                    HapticManager.shared.lightImpact()
                    // Change profile photo
                }) {
                    ZStack {
                        Circle()
                            .fill(Color.blue)
                            .frame(width: 36, height: 36)

                        Image(systemName: "camera.fill")
                            .font(.system(size: 16))
                            .foregroundColor(.white)
                    }
                }
                .offset(x: -8, y: -8)
            }

            Text("Change Photo")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.blue)
        }
    }
}

struct FormField: View {
    let title: String
    @Binding var text: String
    let placeholder: String
    var prefix: String? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.secondary)

            HStack(spacing: 8) {
                if let prefix = prefix {
                    Text(prefix)
                        .font(.system(size: 16))
                        .foregroundColor(.secondary)
                }

                TextField(placeholder, text: $text)
                    .font(.system(size: 16))
            }
            .padding(12)
            .background(Color(.systemGray6))
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color(.systemGray4), lineWidth: 1)
            )
        }
    }
}

struct InterestPickerView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var selectedInterests: Set<String>
    let availableInterests: [String]

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: [
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ], spacing: 12) {
                    ForEach(availableInterests, id: \.self) { interest in
                        Button(action: {
                            HapticManager.shared.selection()
                            withAnimation {
                                if selectedInterests.contains(interest) {
                                    selectedInterests.remove(interest)
                                } else {
                                    selectedInterests.insert(interest)
                                }
                            }
                        }) {
                            HStack {
                                Image(systemName: selectedInterests.contains(interest) ? "checkmark.circle.fill" : "circle")
                                    .font(.system(size: 18))
                                    .foregroundColor(selectedInterests.contains(interest) ? .blue : .secondary)

                                Text(interest)
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(.primary)

                                Spacer()
                            }
                            .padding(12)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(selectedInterests.contains(interest) ? Color.blue.opacity(0.1) : Color(.systemGray6))
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(selectedInterests.contains(interest) ? Color.blue : Color.clear, lineWidth: 2)
                            )
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Select Interests")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        HapticManager.shared.mediumImpact()
                        dismiss()
                    }
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.blue)
                }
            }
        }
    }
}

#Preview {
    EditProfileView(user: MockDataService.shared.currentUser)
}
