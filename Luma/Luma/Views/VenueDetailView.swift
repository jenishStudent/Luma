//
//  VenueDetailView.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI
import MapKit

struct VenueDetailView: View {
    @StateObject private var viewModel = VenueViewModel()
    let venue: Venue
    @Environment(\.dismiss) var dismiss
    @State private var showingInvite = false
    @State private var showPhotoGallery = false

    init(venue: Venue) {
        self.venue = venue
    }

    private func calculateDistance() -> Double {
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
        ScrollView {
            VStack(spacing: 0) {
                headerImage
                venueInfo
                interestedUsers
                venueDetails
                upcomingEventsSection
                mapSection
                actionSection
            }
        }
        .background(Color(.systemGroupedBackground))
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.primary)
                }
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {}) {
                    Image(systemName: "square.and.arrow.up")
                        .font(.system(size: 18))
                        .foregroundColor(.primary)
                }
            }
        }
        .onAppear {
            viewModel.selectVenue(venue)
        }
        .sheet(isPresented: $showingInvite) {
            InviteFriendsView(venue: venue, interestedUsers: viewModel.matchedFriends)
        }
        .fullScreenCover(isPresented: $showPhotoGallery) {
            if !venue.images.isEmpty {
                PhotoGalleryView(images: venue.images)
            }
        }
    }

    private var headerImage: some View {
        Button(action: {
            HapticManager.shared.lightImpact()
            showPhotoGallery = true
        }) {
            Rectangle()
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 0.7, green: 0.5, blue: 0.4),
                            Color(red: 0.6, green: 0.4, blue: 0.3)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(height: 300)
        }
            .overlay(
                VStack {
                    Spacer()
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                ForEach(0..<Int(venue.rating), id: \.self) { _ in
                                    Image(systemName: "star.fill")
                                        .font(.system(size: 12))
                                        .foregroundColor(.yellow)
                                }
                            }

                            Text(String(format: "%.1f", venue.rating))
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.white)
                        }
                        Spacer()
                    }
                    .padding(16)
                }
            )
    }

    private var venueInfo: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text(venue.name)
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.primary)

                    HStack(spacing: 4) {
                        Image(systemName: venue.category.icon)
                            .font(.system(size: 14))
                            .foregroundColor(.secondary)

                        Text(venue.category.rawValue)
                            .font(.system(size: 15))
                            .foregroundColor(.secondary)

                        Text("·")
                            .foregroundColor(.secondary)

                        ForEach(0..<venue.priceLevel, id: \.self) { _ in
                            Text("$")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(.green)
                        }
                    }
                }
                Spacer()
            }

            Text(venue.description)
                .font(.system(size: 15))
                .foregroundColor(.secondary)
                .lineSpacing(4)

            HStack(spacing: 8) {
                Image(systemName: "mappin.circle.fill")
                    .font(.system(size: 16))
                    .foregroundColor(.blue)

                Text(venue.address)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)

                Spacer()

                HStack(spacing: 4) {
                    Image(systemName: "location.fill")
                        .font(.system(size: 12))
                        .foregroundColor(.green)

                    Text(String(format: "%.1f mi away", calculateDistance()))
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(.green)
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(
                    Capsule()
                        .fill(Color.green.opacity(0.1))
                )
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(venue.tags, id: \.self) { tag in
                        Text(tag)
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(.blue)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(
                                Capsule()
                                    .fill(Color.blue.opacity(0.1))
                            )
                    }
                }
            }

            Divider()
                .padding(.vertical, 12)

            // Contact Info
            VStack(alignment: .leading, spacing: 12) {
                if let hours = venue.hours {
                    HStack(spacing: 12) {
                        Image(systemName: "clock.fill")
                            .font(.system(size: 16))
                            .foregroundColor(.blue)
                            .frame(width: 24)

                        Text(hours)
                            .font(.system(size: 14))
                            .foregroundColor(.secondary)
                    }
                }

                if let phone = venue.phone {
                    Button(action: {
                        if let url = URL(string: "tel://\(phone.filter { $0.isNumber })") {
                            UIApplication.shared.open(url)
                        }
                    }) {
                        HStack(spacing: 12) {
                            Image(systemName: "phone.fill")
                                .font(.system(size: 16))
                                .foregroundColor(.blue)
                                .frame(width: 24)

                            Text(phone)
                                .font(.system(size: 14))
                                .foregroundColor(.blue)
                        }
                    }
                }

                if let website = venue.website {
                    Button(action: {
                        if let url = URL(string: "https://\(website)") {
                            UIApplication.shared.open(url)
                        }
                    }) {
                        HStack(spacing: 12) {
                            Image(systemName: "globe")
                                .font(.system(size: 16))
                                .foregroundColor(.blue)
                                .frame(width: 24)

                            Text(website)
                                .font(.system(size: 14))
                                .foregroundColor(.blue)
                        }
                    }
                }
            }
        }
        .padding(16)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .padding(.horizontal, 16)
        .padding(.top, 16)
    }

    private var interestedUsers: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("\(viewModel.matchedFriends.count) friends interested")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.primary)

                Spacer()

                Button(action: {
                    showingInvite = true
                }) {
                    Text("See All")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.blue)
                }
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(viewModel.matchedFriends.prefix(5)) { user in
                        VStack(spacing: 6) {
                            ZStack {
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [.purple, .pink],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 60, height: 60)

                                Image(systemName: user.profileImage)
                                    .font(.system(size: 26))
                                    .foregroundColor(.white)
                            }

                            Text(user.name)
                                .font(.system(size: 12))
                                .foregroundColor(.primary)
                                .lineLimit(1)
                        }
                        .frame(width: 70)
                    }
                }
            }
        }
        .padding(16)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .padding(.horizontal, 16)
        .padding(.top, 12)
    }

    private var venueDetails: some View {
        VStack(spacing: 12) {
            DetailRow(icon: "clock.fill", title: "Hours", value: "9:00 AM - 11:00 PM")
            Divider()
            DetailRow(icon: "phone.fill", title: "Phone", value: "(555) 123-4567")
            Divider()
            DetailRow(icon: "globe", title: "Website", value: "Visit Website")
        }
        .padding(16)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .padding(.horizontal, 16)
        .padding(.top, 12)
    }

    private var upcomingEventsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                HStack(spacing: 6) {
                    Image(systemName: "calendar.badge.clock")
                        .font(.system(size: 18))
                        .foregroundColor(.blue)

                    Text("Upcoming Events")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.primary)
                }

                Spacer()

                Text("See All")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.blue)
            }

            VStack(spacing: 12) {
                EventCard(
                    title: "Live Jazz Night",
                    date: "Tonight, 8:00 PM",
                    attendees: 24,
                    icon: "music.note"
                )

                EventCard(
                    title: "Wine Tasting Evening",
                    date: "Tomorrow, 6:00 PM",
                    attendees: 18,
                    icon: "wineglass"
                )

                EventCard(
                    title: "Weekend Brunch Special",
                    date: "Saturday, 11:00 AM",
                    attendees: 32,
                    icon: "fork.knife"
                )
            }
        }
        .padding(16)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .padding(.horizontal, 16)
        .padding(.top, 12)
    }

    private var mapSection: some View {
        Map(coordinateRegion: .constant(MKCoordinateRegion(
            center: venue.coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        )), annotationItems: [venue]) { venue in
            MapMarker(coordinate: venue.coordinate, tint: .red)
        }
        .frame(height: 200)
        .cornerRadius(12)
        .padding(.horizontal, 16)
        .padding(.top, 12)
    }

    private var actionSection: some View {
        VStack(spacing: 12) {
            Button(action: {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                    viewModel.toggleInterest()
                }
            }) {
                HStack {
                    Image(systemName: viewModel.isInterested ? "heart.fill" : "heart")
                        .font(.system(size: 18, weight: .semibold))

                    Text(viewModel.isInterested ? "Interested" : "I'm Interested")
                        .font(.system(size: 17, weight: .semibold))
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(viewModel.isInterested ? Color.pink : Color.blue)
                )
            }

            Button(action: {
                showingInvite = true
            }) {
                HStack {
                    Image(systemName: "person.2.fill")
                        .font(.system(size: 18, weight: .semibold))

                    Text("Invite Friends")
                        .font(.system(size: 17, weight: .semibold))
                }
                .foregroundColor(.primary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(.systemGray5))
                )
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 20)
    }
}

struct DetailRow: View {
    let icon: String
    let title: String
    let value: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 16))
                .foregroundColor(.blue)
                .frame(width: 24)

            Text(title)
                .font(.system(size: 15))
                .foregroundColor(.secondary)

            Spacer()

            Text(value)
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(.primary)
        }
    }
}

struct EventCard: View {
    let title: String
    let date: String
    let attendees: Int
    let icon: String

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color.blue.opacity(0.2), Color.purple.opacity(0.2)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 50, height: 50)

                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.blue, .purple],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.primary)

                HStack(spacing: 4) {
                    Image(systemName: "clock")
                        .font(.system(size: 11))
                        .foregroundColor(.secondary)

                    Text(date)
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                }
            }

            Spacer()

            HStack(spacing: 4) {
                Image(systemName: "person.2.fill")
                    .font(.system(size: 12))
                    .foregroundColor(.blue)

                Text("\(attendees)")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.blue)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(
                Capsule()
                    .fill(Color.blue.opacity(0.1))
            )
        }
        .padding(12)
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

#Preview {
    NavigationStack {
        VenueDetailView(venue: MockDataService.shared.venues[0])
    }
}
