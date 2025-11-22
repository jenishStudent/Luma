//
//  NotificationsView.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI

struct NotificationsView: View {
    @State private var notifications: [AppNotification] = MockDataService.shared.notifications
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 0) {
                    ForEach(notifications) { notification in
                        NotificationRow(notification: notification)
                            .onTapGesture {
                                HapticManager.shared.lightImpact()
                                // Handle notification tap
                            }
                    }
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Notifications")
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

struct NotificationRow: View {
    let notification: AppNotification

    var body: some View {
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
                    .frame(width: 48, height: 48)

                Image(systemName: notification.user.profileImage)
                    .font(.system(size: 22))
                    .foregroundColor(.white)

                // Notification type badge
                Circle()
                    .fill(typeColor)
                    .frame(width: 20, height: 20)
                    .overlay(
                        Image(systemName: typeIcon)
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(.white)
                    )
                    .offset(x: 16, y: 16)
            }

            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 4) {
                    Text(notification.user.name)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.primary)

                    if notification.user.isVerified {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: 12))
                            .foregroundColor(.blue)
                    }

                    Text(notification.message)
                        .font(.system(size: 15))
                        .foregroundColor(.secondary)
                }
                .lineLimit(2)

                Text(notification.timeAgo)
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
            }

            Spacer()

            if !notification.isRead {
                Circle()
                    .fill(Color.blue)
                    .frame(width: 8, height: 8)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(notification.isRead ? Color(.systemBackground) : Color.blue.opacity(0.05))
    }

    private var typeColor: Color {
        switch notification.type {
        case .like:
            return .red
        case .comment:
            return .green
        case .follow:
            return .blue
        case .mention:
            return .purple
        case .venueInterest:
            return .orange
        }
    }

    private var typeIcon: String {
        switch notification.type {
        case .like:
            return "heart.fill"
        case .comment:
            return "bubble.right.fill"
        case .follow:
            return "person.fill"
        case .mention:
            return "at"
        case .venueInterest:
            return "mappin.circle.fill"
        }
    }
}

#Preview {
    NotificationsView()
}
