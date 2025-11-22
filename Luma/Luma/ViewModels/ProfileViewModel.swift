//
//  ProfileViewModel.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import Foundation
import Combine

@MainActor
class ProfileViewModel: ObservableObject {
    @Published var user: User
    @Published var userPosts: [Post] = []
    @Published var interestedVenues: [Venue] = []
    @Published var isFollowing: Bool = false

    init(user: User) {
        self.user = user
        loadUserData()
    }

    private func loadUserData() {
        userPosts = MockDataService.shared.posts.filter { $0.user.id == user.id }
        interestedVenues = MockDataService.shared.venues.filter { venue in
            venue.interestedUsers.contains(where: { $0.id == user.id })
        }
    }

    func toggleFollow() {
        isFollowing.toggle()
    }
}
