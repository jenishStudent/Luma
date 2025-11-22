//
//  FeedViewModel.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import Foundation
import Combine

@MainActor
class FeedViewModel: ObservableObject {
    @Published var posts: [Post] = []
    @Published var isLoading: Bool = false
    @Published var currentUser: User?
    @Published var suggestedUsers: [User] = []

    init() {
        loadMockData()
    }

    private func loadMockData() {
        currentUser = MockDataService.shared.currentUser
        suggestedUsers = MockDataService.shared.suggestedUsers
        posts = MockDataService.shared.posts
    }

    func toggleLike(for post: Post) {
        if let index = posts.firstIndex(where: { $0.id == post.id }) {
            posts[index].isLiked.toggle()
            posts[index].likes += posts[index].isLiked ? 1 : -1
        }
    }

    func expressInterest(in venue: Venue) {
        guard let currentUser = currentUser else { return }
        if let postIndex = posts.firstIndex(where: { $0.venue?.id == venue.id }) {
            if !posts[postIndex].venue!.interestedUsers.contains(where: { $0.id == currentUser.id }) {
                posts[postIndex].venue?.interestedUsers.append(currentUser)
            }
        }
    }

    func refreshFeed() {
        isLoading = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.loadMockData()
            self.isLoading = false
        }
    }
}
