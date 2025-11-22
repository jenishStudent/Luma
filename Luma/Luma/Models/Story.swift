//
//  Story.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import Foundation

struct Story: Identifiable, Codable, Hashable {
    let id: UUID
    let venue: Venue
    let mediaUrl: String
    let mediaType: MediaType
    let timestamp: Date
    let duration: Double
    var isViewed: Bool

    init(id: UUID = UUID(), venue: Venue, mediaUrl: String, mediaType: MediaType, timestamp: Date = Date(), duration: Double = 5.0, isViewed: Bool = false) {
        self.id = id
        self.venue = venue
        self.mediaUrl = mediaUrl
        self.mediaType = mediaType
        self.timestamp = timestamp
        self.duration = duration
        self.isViewed = isViewed
    }

    var timeAgo: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated
        return formatter.localizedString(for: timestamp, relativeTo: Date())
    }
}
