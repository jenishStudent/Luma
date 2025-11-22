//
//  VenuesView.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI

struct VenuesView: View {
    @StateObject private var viewModel = VenueViewModel()
    @State private var selectedCategory: VenueCategory?
    @State private var searchText = ""

    var filteredVenues: [Venue] {
        var venues = viewModel.venues

        if let category = selectedCategory {
            venues = venues.filter { $0.category == category }
        }

        if !searchText.isEmpty {
            venues = venues.filter { venue in
                venue.name.localizedCaseInsensitiveContains(searchText) ||
                venue.description.localizedCaseInsensitiveContains(searchText)
            }
        }

        return venues.sorted { $0.popularityScore > $1.popularityScore }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    SearchBar(text: $searchText, placeholder: "Search venues...")
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(Color(.systemBackground))

                    categoryFilter

                    LazyVStack(spacing: 16) {
                        ForEach(filteredVenues) { venue in
                            NavigationLink(destination: VenueDetailView(venue: venue)) {
                                VenueCard(venue: venue)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding()
                    .padding(.bottom, 80)
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Discover Places")
            .navigationBarTitleDisplayMode(.large)
            .refreshable {
                await viewModel.refreshVenues()
            }
        }
    }

    private var categoryFilter: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                CategoryChip(
                    title: "All",
                    isSelected: selectedCategory == nil,
                    action: { selectedCategory = nil }
                )

                ForEach(VenueCategory.allCases, id: \.self) { category in
                    CategoryChip(
                        title: category.rawValue,
                        icon: category.icon,
                        isSelected: selectedCategory == category,
                        action: { selectedCategory = category }
                    )
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
        }
        .background(Color(.systemBackground))
    }
}

struct VenueCard: View {
    let venue: Venue

    private func calculateDistance(to venue: Venue) -> Double {
        // Mock user location (San Francisco)
        let userLat = 37.7749
        let userLon = -122.4194

        let lat1 = userLat * .pi / 180
        let lat2 = venue.latitude * .pi / 180
        let dLat = (venue.latitude - userLat) * .pi / 180
        let dLon = (venue.longitude - userLon) * .pi / 180

        let a = sin(dLat/2) * sin(dLat/2) +
                cos(lat1) * cos(lat2) *
                sin(dLon/2) * sin(dLon/2)
        let c = 2 * atan2(sqrt(a), sqrt(1-a))

        let earthRadius = 3958.8 // miles
        return earthRadius * c
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack(alignment: .topTrailing) {
                if !venue.images.isEmpty, let imageUrl = venue.images.first, imageUrl.starts(with: "http") {
                    AsyncImage(url: URL(string: imageUrl)) { phase in
                        switch phase {
                        case .empty:
                            placeholderGradient
                        case .success(let image):
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(height: 160)
                                .clipped()
                        case .failure:
                            placeholderGradient
                        @unknown default:
                            placeholderGradient
                        }
                    }
                    .frame(height: 160)
                } else {
                    placeholderGradient
                }

                // Rating badge
                HStack {
                    ForEach(0..<Int(venue.rating), id: \.self) { _ in
                        Image(systemName: "star.fill")
                            .font(.system(size: 10))
                            .foregroundColor(.yellow)
                    }

                    Text(String(format: "%.1f", venue.rating))
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.white)
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(
                    Capsule()
                        .fill(.black.opacity(0.6))
                        .overlay(
                            Capsule()
                                .stroke(.white.opacity(0.2), lineWidth: 1)
                        )
                )
                .padding(12)
            }

            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(venue.name)
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.primary)
                            .lineLimit(1)

                        HStack(spacing: 4) {
                            Image(systemName: venue.category.icon)
                                .font(.system(size: 12))
                                .foregroundColor(.secondary)

                            Text(venue.category.rawValue)
                                .font(.system(size: 14))
                                .foregroundColor(.secondary)

                            Text("·")
                                .foregroundColor(.secondary)

                            ForEach(0..<venue.priceLevel, id: \.self) { _ in
                                Text("$")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.green)
                            }
                        }
                    }

                    Spacer()
                }

                Text(venue.description)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .lineLimit(2)

                if !venue.interestedUsers.isEmpty {
                    HStack(spacing: -8) {
                        ForEach(venue.interestedUsers.prefix(3)) { user in
                            ZStack {
                                Circle()
                                    .fill(Color(.systemBackground))
                                    .frame(width: 32, height: 32)

                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [.purple, .pink],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 28, height: 28)

                                Image(systemName: user.profileImage)
                                    .font(.system(size: 12))
                                    .foregroundColor(.white)
                            }
                        }

                        Text("\(venue.interestedUsers.count) friend\(venue.interestedUsers.count == 1 ? "" : "s") interested")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(.blue)
                            .padding(.leading, 12)
                    }
                }

                HStack(spacing: 8) {
                    HStack(spacing: 4) {
                        Image(systemName: "mappin.circle.fill")
                            .font(.system(size: 12))
                            .foregroundColor(.blue)

                        Text(venue.address)
                            .font(.system(size: 13))
                            .foregroundColor(.secondary)
                            .lineLimit(1)
                    }

                    Spacer()

                    HStack(spacing: 4) {
                        Image(systemName: "location.fill")
                            .font(.system(size: 10))
                            .foregroundColor(.green)

                        Text(String(format: "%.1f mi", calculateDistance(to: venue)))
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.green)
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(
                        Capsule()
                            .fill(Color.green.opacity(0.1))
                    )
                }
            }
            .padding(16)
        }
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 2)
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
                .frame(height: 160)

            Image(systemName: venue.category.icon)
                .font(.system(size: 70, weight: .thin))
                .foregroundStyle(
                    LinearGradient(
                        colors: [.white.opacity(0.2), .white.opacity(0.05)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .offset(x: 25, y: -15)

            ProgressView()
                .tint(.white)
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

struct CategoryChip: View {
    let title: String
    var icon: String? = nil
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                action()
            }
        }) {
            HStack(spacing: 6) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.system(size: 14))
                }

                Text(title)
                    .font(.system(size: 14, weight: .medium))
            }
            .foregroundColor(isSelected ? .white : .primary)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(
                Capsule()
                    .fill(isSelected ? Color.blue : Color(.systemGray6))
            )
        }
    }
}

#Preview {
    VenuesView()
}
