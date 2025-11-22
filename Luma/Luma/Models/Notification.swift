//
//  Notification.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import Foundation

enum NotificationType: String, Codable {
    case like
    case comment
    case follow
    case mention
    case venueInterest
}

struct AppNotification: Identifiable, Codable, Hashable {
    let id: UUID
    let type: NotificationType
    let user: User
    let post: Post?
    let venue: Venue?
    let timestamp: Date
    var isRead: Bool

    init(id: UUID = UUID(), type: NotificationType, user: User, post: Post? = nil, venue: Venue? = nil, timestamp: Date = Date(), isRead: Bool = false) {
        self.id = id
        self.type = type
        self.user = user
        self.post = post
        self.venue = venue
        self.timestamp = timestamp
        self.isRead = isRead
    }

    var timeAgo: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .short
        return formatter.localizedString(for: timestamp, relativeTo: Date())
    }

    var message: String {
        switch type {
        case .like:
            return "liked your post"
        case .comment:
            return "commented on your post"
        case .follow:
            return "started following you"
        case .mention:
            return "mentioned you in a post"
        case .venueInterest:
            if let venue = venue {
                return "is interested in \(venue.name)"
            }
            return "is interested in a venue"
        }
    }
}
