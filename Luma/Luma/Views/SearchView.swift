//
//  SearchView.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI

struct SearchView: View {
    @State private var searchText = ""
    @State private var selectedFilter = SearchFilter.all
    @StateObject private var feedViewModel = FeedViewModel()
    @StateObject private var venueViewModel = VenueViewModel()
    @State private var selectedUser: User?

    enum SearchFilter: String, CaseIterable {
        case all = "All"
        case people = "People"
        case venues = "Venues"
        case posts = "Posts"
    }

    var filteredPeople: [User] {
        guard !searchText.isEmpty else { return feedViewModel.suggestedUsers }
        return feedViewModel.suggestedUsers.filter { user in
            user.name.localizedCaseInsensitiveContains(searchText) ||
            user.username.localizedCaseInsensitiveContains(searchText)
        }
    }

    var filteredVenues: [Venue] {
        guard !searchText.isEmpty else { return venueViewModel.venues }
        return venueViewModel.venues.filter { venue in
            venue.name.localizedCaseInsensitiveContains(searchText) ||
            venue.description.localizedCaseInsensitiveContains(searchText)
        }
    }

    var filteredPosts: [Post] {
        guard !searchText.isEmpty else { return feedViewModel.posts }
        return feedViewModel.posts.filter { post in
            post.content.localizedCaseInsensitiveContains(searchText) ||
            post.hashtags.contains(where: { $0.localizedCaseInsensitiveContains(searchText) })
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    SearchBar(text: $searchText, placeholder: "Search people, venues, or posts...")
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(Color(.systemBackground))

                    filterSection

                    if searchText.isEmpty {
                        EmptyStateView(
                            icon: "magnifyingglass",
                            title: "Start Searching",
                            message: "Search for people, venues, or posts to find what you're looking for"
                        )
                        .padding(.bottom, 80)
                    } else if filteredPeople.isEmpty && filteredVenues.isEmpty && filteredPosts.isEmpty {
                        EmptyStateView(
                            icon: "exclamationmark.magnifyingglass",
                            title: "No Results Found",
                            message: "Try adjusting your search or check your filters"
                        )
                        .padding(.bottom, 80)
                    } else {
                        LazyVStack(spacing: 16) {
                            if selectedFilter == .all || selectedFilter == .people {
                                if !filteredPeople.isEmpty {
                                    sectionHeader(title: "People", count: filteredPeople.count)

                                    ForEach(filteredPeople.prefix(5)) { user in
                                        Button(action: {
                                            selectedUser = user
                                        }) {
                                            UserSearchRow(user: user)
                                        }
                                    }
                                }
                            }

                            if selectedFilter == .all || selectedFilter == .venues {
                                if !filteredVenues.isEmpty {
                                    sectionHeader(title: "Venues", count: filteredVenues.count)

                                    ForEach(filteredVenues.prefix(5)) { venue in
                                        NavigationLink(destination: VenueDetailView(venue: venue)) {
                                            VenueSearchRow(venue: venue)
                                        }
                                        .buttonStyle(PlainButtonStyle())
                                    }
                                }
                            }

                            if selectedFilter == .all || selectedFilter == .posts {
                                if !filteredPosts.isEmpty {
                                    sectionHeader(title: "Posts", count: filteredPosts.count)

                                    ForEach(filteredPosts.prefix(5)) { post in
                                        PostCard(post: post, onLike: {}, onUserTap: {
                                            selectedUser = post.user
                                        })
                                    }
                                }
                            }
                        }
                        .padding()
                        .padding(.bottom, 80)
                    }
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Search")
            .navigationBarTitleDisplayMode(.large)
            .sheet(item: $selectedUser) { user in
                ProfileView(user: user)
            }
        }
    }

    private var filterSection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(SearchFilter.allCases, id: \.self) { filter in
                    CategoryChip(
                        title: filter.rawValue,
                        isSelected: selectedFilter == filter,
                        action: { selectedFilter = filter }
                    )
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
        }
        .background(Color(.systemBackground))
    }

    private func sectionHeader(title: String, count: Int) -> some View {
        HStack {
            Text(title)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.primary)

            Spacer()

            Text("\(count) result\(count == 1 ? "" : "s")")
                .font(.system(size: 14))
                .foregroundColor(.secondary)
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
    }
}

struct UserSearchRow: View {
    let user: User

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: getUserGradientColors(),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 56, height: 56)

                Image(systemName: user.profileImage)
                    .font(.system(size: 24, weight: .medium))
                    .foregroundColor(.white)
            }

            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 4) {
                    Text(user.name)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.primary)

                    if user.isVerified {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: 12))
                            .foregroundColor(.blue)
                    }
                }

                Text("@\(user.username) · \(user.followers) followers")
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 14))
                .foregroundColor(.secondary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color(.systemBackground))
        .cornerRadius(12)
    }

    private func getUserGradientColors() -> [Color] {
        // Create unique gradient based on user ID
        let seed = abs(user.id.hashValue)
        let gradients: [[Color]] = [
            [Color(red: 0.95, green: 0.45, blue: 0.65), Color(red: 0.75, green: 0.25, blue: 0.85)], // Pink-Purple
            [Color(red: 0.35, green: 0.55, blue: 0.95), Color(red: 0.15, green: 0.75, blue: 0.95)], // Blue
            [Color(red: 0.95, green: 0.55, blue: 0.25), Color(red: 0.95, green: 0.35, blue: 0.55)], // Orange-Pink
            [Color(red: 0.45, green: 0.85, blue: 0.55), Color(red: 0.25, green: 0.65, blue: 0.85)], // Green-Blue
            [Color(red: 0.85, green: 0.35, blue: 0.75), Color(red: 0.55, green: 0.45, blue: 0.95)], // Magenta-Purple
            [Color(red: 0.95, green: 0.65, blue: 0.25), Color(red: 0.95, green: 0.45, blue: 0.45)], // Orange-Red
            [Color(red: 0.55, green: 0.45, blue: 0.95), Color(red: 0.75, green: 0.35, blue: 0.85)], // Purple
            [Color(red: 0.25, green: 0.75, blue: 0.75), Color(red: 0.45, green: 0.55, blue: 0.95)]  // Cyan-Blue
        ]
        return gradients[seed % gradients.count]
    }
}

struct VenueSearchRow: View {
    let venue: Venue

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: getVenueGradientColors(),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 60, height: 60)
                    .cornerRadius(12)

                Image(systemName: venue.category.icon)
                    .font(.system(size: 24, weight: .medium))
                    .foregroundColor(.white.opacity(0.9))
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(venue.name)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.primary)

                HStack(spacing: 4) {
                    Image(systemName: venue.category.icon)
                        .font(.system(size: 12))
                        .foregroundColor(.secondary)

                    Text(venue.category.rawValue)
                        .font(.system(size: 14))
                        .foregroundColor(.secondary)

                    Text("·")
                        .foregroundColor(.secondary)

                    HStack(spacing: 2) {
                        ForEach(0..<Int(venue.rating), id: \.self) { _ in
                            Image(systemName: "star.fill")
                                .font(.system(size: 10))
                                .foregroundColor(.yellow)
                        }
                    }
                }
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 14))
                .foregroundColor(.secondary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color(.systemBackground))
        .cornerRadius(12)
    }

    private func getVenueGradientColors() -> [Color] {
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
    SearchView()
}
