//
//  FeedView.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI

struct FeedView: View {
    @StateObject private var viewModel = FeedViewModel()
    @State private var selectedUser: User?
    @State private var showStory = false
    @State private var selectedStoryIndex = 0
    @State private var showNotifications = false
    @State private var showMap = false
    @State private var selectedFeedFilter: FeedFilter = .all

    enum FeedFilter: String, CaseIterable {
        case all = "All"
        case following = "Following"
        case nearby = "Nearby"
        case trending = "Trending"
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    header
                    filterSection
                    storiesSection
                    suggestedUsersSection
                    postsSection
                }
                .padding(.bottom, 80)
            }
            .background(Color(.systemGroupedBackground))
            .navigationBarHidden(true)
            .refreshable {
                viewModel.refreshFeed()
            }
            .fullScreenCover(isPresented: $showStory) {
                if !MockDataService.shared.stories.isEmpty {
                    StoryView(stories: MockDataService.shared.stories, isPresented: $showStory)
                }
            }
            .sheet(isPresented: $showNotifications) {
                NotificationsView()
            }
            .sheet(isPresented: $showMap) {
                VenuesMapView()
            }
        }
    }

    private var filterSection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(FeedFilter.allCases, id: \.self) { filter in
                    Button(action: {
                        HapticManager.shared.selection()
                        withAnimation(.spring(response: 0.3)) {
                            selectedFeedFilter = filter
                        }
                    }) {
                        Text(filter.rawValue)
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(selectedFeedFilter == filter ? .white : .primary)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(
                                Capsule()
                                    .fill(selectedFeedFilter == filter ? Color.blue : Color(.systemGray6))
                            )
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
        }
        .background(Color(.systemBackground))
    }

    private var storiesSection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(Array(MockDataService.shared.stories.enumerated()), id: \.element.id) { index, story in
                    Button(action: {
                        HapticManager.shared.lightImpact()
                        selectedStoryIndex = index
                        showStory = true
                    }) {
                        VStack(spacing: 6) {
                            ZStack {
                                Circle()
                                    .stroke(
                                        LinearGradient(
                                            colors: story.isViewed ? [.gray] : [.purple, .pink, .orange],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        ),
                                        lineWidth: 3
                                    )
                                    .frame(width: 72, height: 72)

                                Circle()
                                    .fill(Color(.systemBackground))
                                    .frame(width: 66, height: 66)

                                ZStack {
                                    Circle()
                                        .fill(
                                            LinearGradient(
                                                colors: getVenueGradient(for: story.venue.category),
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )
                                        .frame(width: 64, height: 64)

                                    Image(systemName: story.venue.category.icon)
                                        .font(.system(size: 28))
                                        .foregroundColor(.white)
                                }
                            }

                            Text(story.venue.name)
                                .font(.system(size: 11))
                                .foregroundColor(.primary)
                                .lineLimit(1)
                                .frame(width: 72)
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
        }
        .background(Color(.systemBackground))
    }

    private func getVenueGradient(for category: VenueCategory) -> [Color] {
        switch category {
        case .restaurant:
            return [Color(red: 0.95, green: 0.65, blue: 0.45), Color(red: 0.85, green: 0.55, blue: 0.35)]
        case .bar:
            return [Color(red: 0.45, green: 0.35, blue: 0.65), Color(red: 0.35, green: 0.25, blue: 0.55)]
        case .cafe:
            return [Color(red: 0.85, green: 0.70, blue: 0.55), Color(red: 0.75, green: 0.60, blue: 0.45)]
        case .club:
            return [Color(red: 0.75, green: 0.25, blue: 0.45), Color(red: 0.55, green: 0.15, blue: 0.35)]
        case .park:
            return [Color(red: 0.45, green: 0.75, blue: 0.55), Color(red: 0.35, green: 0.65, blue: 0.45)]
        case .museum:
            return [Color(red: 0.65, green: 0.55, blue: 0.75), Color(red: 0.55, green: 0.45, blue: 0.65)]
        case .theater:
            return [Color(red: 0.85, green: 0.35, blue: 0.45), Color(red: 0.75, green: 0.25, blue: 0.35)]
        case .concert:
            return [Color(red: 0.95, green: 0.75, blue: 0.25), Color(red: 0.85, green: 0.65, blue: 0.15)]
        case .event:
            return [Color(red: 0.55, green: 0.75, blue: 0.95), Color(red: 0.45, green: 0.65, blue: 0.85)]
        case .other:
            return [Color(red: 0.75, green: 0.75, blue: 0.75), Color(red: 0.65, green: 0.65, blue: 0.65)]
        }
    }

    private var header: some View {
        HStack {
            Button(action: {
                HapticManager.shared.lightImpact()
                showMap = true
            }) {
                Image(systemName: "map")
                    .font(.system(size: 22))
                    .foregroundColor(.primary)
            }

            Spacer()

            Text("Babagang")
                .font(.system(size: 20, weight: .semibold))

            Spacer()

            Button(action: {
                HapticManager.shared.lightImpact()
                showNotifications = true
            }) {
                ZStack(alignment: .topTrailing) {
                    Image(systemName: "bell")
                        .font(.system(size: 22))
                        .foregroundColor(.primary)

                    // Unread badge
                    if MockDataService.shared.notifications.contains(where: { !$0.isRead }) {
                        Circle()
                            .fill(Color.red)
                            .frame(width: 8, height: 8)
                            .offset(x: 2, y: -2)
                    }
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(Color(.systemBackground))
    }

    private var suggestedUsersSection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(viewModel.suggestedUsers) { user in
                    Button(action: {
                        selectedUser = user
                    }) {
                        VStack(spacing: 6) {
                            ZStack {
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [.purple, .pink, .orange],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 72, height: 72)

                                Circle()
                                    .fill(Color(.systemBackground))
                                    .frame(width: 68, height: 68)

                                Image(systemName: user.profileImage)
                                    .font(.system(size: 32))
                                    .foregroundStyle(
                                        LinearGradient(
                                            colors: [.purple, .pink],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                            }

                            Text(user.name)
                                .font(.system(size: 12))
                                .foregroundColor(.primary)
                                .lineLimit(1)
                        }
                        .frame(width: 80)
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
        }
        .background(Color(.systemBackground))
        .sheet(item: $selectedUser) { user in
            ProfileView(user: user)
        }
    }

    private var postsSection: some View {
        LazyVStack(spacing: 0) {
            ForEach(viewModel.posts) { post in
                PostCard(post: post, onLike: {
                    viewModel.toggleLike(for: post)
                }, onUserTap: {
                    selectedUser = post.user
                })
            }
        }
    }
}

#Preview {
    FeedView()
}
