//
//  Post.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import Foundation

enum MediaType: String, Codable, Hashable {
    case image
    case video
}

struct PostMedia: Codable, Hashable {
    let url: String
    let type: MediaType
    let thumbnailUrl: String?
}

struct Post: Identifiable, Codable, Hashable {
    let id: UUID
    let user: User
    var venue: Venue?
    let content: String
    let images: [String] // Keep for backward compatibility
    let media: [PostMedia]
    let timestamp: Date
    var likes: Int
    var comments: Int
    var shares: Int
    let hashtags: [String]
    var isLiked: Bool

    init(id: UUID = UUID(), user: User, venue: Venue? = nil, content: String, images: [String] = [], media: [PostMedia] = [], timestamp: Date = Date(), likes: Int, comments: Int, shares: Int, hashtags: [String] = [], isLiked: Bool = false) {
        self.id = id
        self.user = user
        self.venue = venue
        self.content = content
        self.images = images
        self.media = media.isEmpty && !images.isEmpty ? images.map { PostMedia(url: $0, type: .image, thumbnailUrl: nil) } : media
        self.timestamp = timestamp
        self.likes = likes
        self.comments = comments
        self.shares = shares
        self.hashtags = hashtags
        self.isLiked = isLiked
    }

    var timeAgo: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .short
        return formatter.localizedString(for: timestamp, relativeTo: Date())
    }
}
