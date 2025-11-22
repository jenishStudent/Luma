//
//  VenueViewModel.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import Foundation
import Combine

@MainActor
class VenueViewModel: ObservableObject {
    @Published var venues: [Venue] = []
    @Published var selectedVenue: Venue?
    @Published var isInterested: Bool = false
    @Published var matchedFriends: [User] = []

    init() {
        loadVenues()
    }

    private func loadVenues() {
        venues = MockDataService.shared.venues
    }

    func selectVenue(_ venue: Venue) {
        selectedVenue = venue
        loadMatchedFriends(for: venue)
        checkIfInterested(in: venue)
    }

    private func loadMatchedFriends(for venue: Venue) {
        matchedFriends = venue.interestedUsers
    }

    private func checkIfInterested(in venue: Venue) {
        let currentUser = MockDataService.shared.currentUser
        isInterested = venue.interestedUsers.contains(where: { $0.id == currentUser.id })
    }

    func toggleInterest() {
        guard let venue = selectedVenue else { return }
        let currentUser = MockDataService.shared.currentUser

        isInterested.toggle()

        if let index = venues.firstIndex(where: { $0.id == venue.id }) {
            if isInterested {
                if !venues[index].interestedUsers.contains(where: { $0.id == currentUser.id }) {
                    venues[index].interestedUsers.append(currentUser)
                }
            } else {
                venues[index].interestedUsers.removeAll(where: { $0.id == currentUser.id })
            }
            selectedVenue = venues[index]
            loadMatchedFriends(for: venues[index])
        }
    }

    func refreshVenues() async {
        try? await Task.sleep(nanoseconds: 1_000_000_000)
        loadVenues()
    }
}
