//
//  Comment.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import Foundation

struct Comment: Identifiable, Codable, Hashable {
    let id: UUID
    let user: User
    let content: String
    let timestamp: Date
    var likes: Int
    var isLiked: Bool

    init(id: UUID = UUID(), user: User, content: String, timestamp: Date = Date(), likes: Int = 0, isLiked: Bool = false) {
        self.id = id
        self.user = user
        self.content = content
        self.timestamp = timestamp
        self.likes = likes
        self.isLiked = isLiked
    }

    var timeAgo: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated
        return formatter.localizedString(for: timestamp, relativeTo: Date())
    }
}
