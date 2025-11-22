//
//  InviteFriendsView.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI

struct InviteFriendsView: View {
    let venue: Venue
    let interestedUsers: [User]
    @Environment(\.dismiss) var dismiss
    @State private var selectedUsers: Set<UUID> = []
    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                SearchBar(text: $searchText, placeholder: "Search friends...")
                    .padding()

                ScrollView {
                    LazyVStack(spacing: 12) {
                        Section {
                            Text("Already Interested")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.secondary)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, 16)
                                .padding(.top, 8)

                            ForEach(interestedUsers) { user in
                                UserInviteRow(user: user, isSelected: selectedUsers.contains(user.id)) {
                                    toggleSelection(for: user)
                                }
                            }
                        }

                        Section {
                            Text("Suggested Friends")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.secondary)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, 16)
                                .padding(.top, 16)

                            ForEach(MockDataService.shared.suggestedUsers.filter { user in
                                !interestedUsers.contains(where: { $0.id == user.id })
                            }) { user in
                                UserInviteRow(user: user, isSelected: selectedUsers.contains(user.id)) {
                                    toggleSelection(for: user)
                                }
                            }
                        }
                    }
                    .padding(.bottom, 100)
                }

                if !selectedUsers.isEmpty {
                    inviteButton
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Invite to \(venue.name)")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }

    private var inviteButton: some View {
        VStack {
            Divider()

            Button(action: {
                dismiss()
            }) {
                Text("Invite \(selectedUsers.count) friend\(selectedUsers.count == 1 ? "" : "s")")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.blue)
                    )
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 16)
        }
        .background(Color(.systemBackground))
    }

    private func toggleSelection(for user: User) {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            if selectedUsers.contains(user.id) {
                selectedUsers.remove(user.id)
            } else {
                selectedUsers.insert(user.id)
            }
        }
    }
}

struct UserInviteRow: View {
    let user: User
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [.purple, .pink],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 50, height: 50)

                    Image(systemName: user.profileImage)
                        .font(.system(size: 22))
                        .foregroundColor(.white)
                }

                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 4) {
                        Text(user.name)
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.primary)

                        if user.isVerified {
                            Image(systemName: "checkmark.seal.fill")
                                .font(.system(size: 12))
                                .foregroundColor(.blue)
                        }
                    }

                    Text("@\(user.username)")
                        .font(.system(size: 14))
                        .foregroundColor(.secondary)
                }

                Spacer()

                ZStack {
                    Circle()
                        .stroke(isSelected ? Color.blue : Color(.systemGray4), lineWidth: 2)
                        .frame(width: 24, height: 24)

                    if isSelected {
                        Circle()
                            .fill(Color.blue)
                            .frame(width: 24, height: 24)

                        Image(systemName: "checkmark")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.white)
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(Color(.systemBackground))
            .cornerRadius(12)
        }
        .padding(.horizontal, 16)
    }
}

struct SearchBar: View {
    @Binding var text: String
    let placeholder: String

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 16))
                .foregroundColor(.secondary)

            TextField(placeholder, text: $text)
                .font(.system(size: 16))

            if !text.isEmpty {
                Button(action: {
                    text = ""
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 16))
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(Color(.systemGray6))
        )
    }
}

#Preview {
    InviteFriendsView(
        venue: MockDataService.shared.venues[0],
        interestedUsers: MockDataService.shared.suggestedUsers
    )
}
