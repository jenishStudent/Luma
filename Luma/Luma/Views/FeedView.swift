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
                    trendingVenuesSection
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

    private var trendingVenuesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                HStack(spacing: 6) {
                    Image(systemName: "flame.fill")
                        .font(.system(size: 18))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.orange, .red],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )

                    Text("Trending Now")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.primary)
                }

                Spacer()

                Button(action: {
                    // Navigate to all trending venues
                }) {
                    Text("See All")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.blue)
                }
            }
            .padding(.horizontal, 20)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(MockDataService.shared.venues.sorted { $0.popularityScore > $1.popularityScore }.prefix(10)) { venue in
                        NavigationLink(destination: VenueDetailView(venue: venue)) {
                            TrendingVenueCard(venue: venue)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding(.horizontal, 20)
            }
        }
        .padding(.vertical, 16)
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

struct TrendingVenueCard: View {
    let venue: Venue

    private func calculateDistance() -> Double {
        let userLat = 37.7749
        let userLon = -122.4194
        let lat1 = userLat * .pi / 180
        let lat2 = venue.latitude * .pi / 180
        let dLat = (venue.latitude - userLat) * .pi / 180
        let dLon = (venue.longitude - userLon) * .pi / 180
        let a = sin(dLat/2) * sin(dLat/2) + cos(lat1) * cos(lat2) * sin(dLon/2) * sin(dLon/2)
        let c = 2 * atan2(sqrt(a), sqrt(1-a))
        return 3958.8 * c
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack(alignment: .topLeading) {
                if !venue.images.isEmpty, let imageUrl = venue.images.first, imageUrl.starts(with: "http") {
                    AsyncImage(url: URL(string: imageUrl)) { phase in
                        switch phase {
                        case .success(let image):
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 220, height: 140)
                                .clipped()
                        default:
                            placeholderGradient
                        }
                    }
                    .frame(width: 220, height: 140)
                } else {
                    placeholderGradient
                }

                HStack(spacing: 4) {
                    Image(systemName: "flame.fill")
                        .font(.system(size: 12))
                        .foregroundColor(.orange)

                    Text("#\(venue.popularityScore)")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(.white)
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(
                    Capsule()
                        .fill(.black.opacity(0.7))
                )
                .padding(8)
            }

            VStack(alignment: .leading, spacing: 8) {
                Text(venue.name)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.primary)
                    .lineLimit(1)

                HStack(spacing: 4) {
                    Image(systemName: venue.category.icon)
                        .font(.system(size: 11))
                        .foregroundColor(.secondary)

                    Text(venue.category.rawValue)
                        .font(.system(size: 12))
                        .foregroundColor(.secondary)

                    Spacer()

                    HStack(spacing: 2) {
                        ForEach(0..<Int(venue.rating), id: \.self) { _ in
                            Image(systemName: "star.fill")
                                .font(.system(size: 10))
                                .foregroundColor(.yellow)
                        }
                    }
                }

                HStack {
                    if !venue.interestedUsers.isEmpty {
                        HStack(spacing: -6) {
                            ForEach(venue.interestedUsers.prefix(3)) { user in
                                ZStack {
                                    Circle()
                                        .fill(Color(.systemBackground))
                                        .frame(width: 20, height: 20)

                                    Circle()
                                        .fill(
                                            LinearGradient(
                                                colors: [.purple, .pink],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )
                                        .frame(width: 18, height: 18)

                                    Image(systemName: user.profileImage)
                                        .font(.system(size: 8))
                                        .foregroundColor(.white)
                                }
                            }

                            Text("\(venue.interestedUsers.count)")
                                .font(.system(size: 11, weight: .medium))
                                .foregroundColor(.blue)
                                .padding(.leading, 6)
                        }
                    }

                    Spacer()

                    HStack(spacing: 2) {
                        Image(systemName: "location.fill")
                            .font(.system(size: 9))
                            .foregroundColor(.green)

                        Text(String(format: "%.1f mi", calculateDistance()))
                            .font(.system(size: 11, weight: .medium))
                            .foregroundColor(.green)
                    }
                }
            }
            .padding(12)
        }
        .frame(width: 220)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 2)
    }

    private var placeholderGradient: some View {
        ZStack {
            Rectangle()
                .fill(
                    LinearGradient(
                        colors: getVenueColors(),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 220, height: 140)

            Image(systemName: venue.category.icon)
                .font(.system(size: 50, weight: .thin))
                .foregroundStyle(
                    LinearGradient(
                        colors: [.white.opacity(0.3), .white.opacity(0.1)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
        }
    }

    private func getVenueColors() -> [Color] {
        switch venue.category {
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
}

#Preview {
    FeedView()
}
