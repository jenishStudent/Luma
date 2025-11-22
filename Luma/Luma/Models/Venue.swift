//
//  Venue.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import Foundation
import CoreLocation

struct Venue: Identifiable, Codable, Hashable {
    let id: UUID
    let name: String
    let category: VenueCategory
    let address: String
    let city: String
    let description: String
    let images: [String]
    let rating: Double
    let priceLevel: Int
    let latitude: Double
    let longitude: Double
    var interestedUsers: [User]
    let popularityScore: Int
    let tags: [String]
    let phone: String?
    let website: String?
    let hours: String?

    init(id: UUID = UUID(), name: String, category: VenueCategory, address: String, city: String, description: String, images: [String], rating: Double, priceLevel: Int, latitude: Double, longitude: Double, interestedUsers: [User] = [], popularityScore: Int, tags: [String] = [], phone: String? = nil, website: String? = nil, hours: String? = nil) {
        self.id = id
        self.name = name
        self.category = category
        self.address = address
        self.city = city
        self.description = description
        self.images = images
        self.rating = rating
        self.priceLevel = priceLevel
        self.latitude = latitude
        self.longitude = longitude
        self.interestedUsers = interestedUsers
        self.popularityScore = popularityScore
        self.tags = tags
        self.phone = phone
        self.website = website
        self.hours = hours
    }

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}

enum VenueCategory: String, Codable, CaseIterable {
    case restaurant = "Restaurant"
    case bar = "Bar"
    case cafe = "Cafe"
    case club = "Club"
    case park = "Park"
    case museum = "Museum"
    case theater = "Theater"
    case concert = "Concert"
    case event = "Event"
    case other = "Other"

    var icon: String {
        switch self {
        case .restaurant: return "fork.knife"
        case .bar: return "wineglass"
        case .cafe: return "cup.and.saucer"
        case .club: return "music.note"
        case .park: return "tree"
        case .museum: return "building.columns"
        case .theater: return "theatermasks"
        case .concert: return "music.mic"
        case .event: return "calendar"
        case .other: return "star"
        }
    }
}
