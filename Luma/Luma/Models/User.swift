//
//  User.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import Foundation

struct User: Identifiable, Codable, Hashable {
    let id: UUID
    let name: String
    let username: String
    let bio: String
    let profileImage: String
    let followers: Int
    let following: Int
    let posts: Int
    let isVerified: Bool
    let interests: [String]
    let photos: [String]

    init(id: UUID = UUID(), name: String, username: String, bio: String, profileImage: String, followers: Int, following: Int, posts: Int, isVerified: Bool = false, interests: [String] = [], photos: [String] = []) {
        self.id = id
        self.name = name
        self.username = username
        self.bio = bio
        self.profileImage = profileImage
        self.followers = followers
        self.following = following
        self.posts = posts
        self.isVerified = isVerified
        self.interests = interests
        self.photos = photos
    }
}
