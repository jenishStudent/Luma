//
//  MapView.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI
import MapKit

struct VenuesMapView: View {
    @StateObject private var viewModel = VenueViewModel()
    @Environment(\.dismiss) var dismiss
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    @State private var selectedVenue: Venue?

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                Map(coordinateRegion: $region, annotationItems: viewModel.venues) { venue in
                    MapAnnotation(coordinate: venue.coordinate) {
                        VenueMapMarker(venue: venue, isSelected: selectedVenue?.id == venue.id)
                            .onTapGesture {
                                HapticManager.shared.lightImpact()
                                withAnimation {
                                    selectedVenue = venue
                                }
                            }
                    }
                }
                .ignoresSafeArea()

                if let venue = selectedVenue {
                    VenueMapCard(venue: venue, onClose: {
                        withAnimation {
                            selectedVenue = nil
                        }
                    })
                    .transition(.move(edge: .bottom))
                    .padding()
                }
            }
            .navigationTitle("Nearby Venues")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {
                        HapticManager.shared.lightImpact()
                        dismiss()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 28))
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
    }
}

struct VenueMapMarker: View {
    let venue: Venue
    let isSelected: Bool

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Circle()
                    .fill(categoryColor)
                    .frame(width: isSelected ? 50 : 40, height: isSelected ? 50 : 40)
                    .shadow(color: .black.opacity(0.3), radius: 4, x: 0, y: 2)

                Image(systemName: venue.category.icon)
                    .font(.system(size: isSelected ? 22 : 18, weight: .semibold))
                    .foregroundColor(.white)
            }
            .scaleEffect(isSelected ? 1.1 : 1.0)
            .animation(.spring(response: 0.3), value: isSelected)
        }
    }

    private var categoryColor: Color {
        switch venue.category {
        case .restaurant: return Color(red: 0.95, green: 0.65, blue: 0.45)
        case .bar: return Color(red: 0.45, green: 0.35, blue: 0.65)
        case .cafe: return Color(red: 0.85, green: 0.70, blue: 0.55)
        case .club: return Color(red: 0.75, green: 0.25, blue: 0.45)
        case .park: return Color(red: 0.45, green: 0.75, blue: 0.55)
        case .museum: return Color(red: 0.65, green: 0.55, blue: 0.75)
        case .theater: return Color(red: 0.85, green: 0.35, blue: 0.45)
        case .concert: return Color(red: 0.95, green: 0.75, blue: 0.25)
        case .event: return Color(red: 0.55, green: 0.75, blue: 0.95)
        case .other: return Color.gray
        }
    }
}

struct VenueMapCard: View {
    let venue: Venue
    let onClose: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Rectangle()
                .fill(
                    LinearGradient(
                        colors: getVenueColors(),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 80, height: 80)
                .cornerRadius(12)
                .overlay(
                    Image(systemName: venue.category.icon)
                        .font(.system(size: 32))
                        .foregroundColor(.white.opacity(0.8))
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(venue.name)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.primary)

                HStack(spacing: 4) {
                    Image(systemName: venue.category.icon)
                        .font(.system(size: 12))
                    Text(venue.category.rawValue)
                        .font(.system(size: 14))
                    Text("·")
                    HStack(spacing: 2) {
                        ForEach(0..<Int(venue.rating), id: \.self) { _ in
                            Image(systemName: "star.fill")
                                .font(.system(size: 10))
                                .foregroundColor(.yellow)
                        }
                    }
                }
                .foregroundColor(.secondary)

                NavigationLink(destination: VenueDetailView(venue: venue)) {
                    Text("View Details")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(.blue)
                }
            }

            Spacer()

            Button(action: onClose) {
                Image(systemName: "xmark.circle.fill")
                    .font(.system(size: 24))
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: -2)
        )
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
    VenuesMapView()
}
