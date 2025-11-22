//
//  MainTabView.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    @StateObject private var feedViewModel = FeedViewModel()

    var body: some View {
        ZStack(alignment: .bottom) {
            Color(.systemGroupedBackground)
                .ignoresSafeArea()

            Group {
                switch selectedTab {
                case 0:
                    FeedView()
                case 1:
                    VenuesView()
                case 2:
                    SearchView()
                case 3:
                    if let currentUser = feedViewModel.currentUser {
                        ProfileView(user: currentUser)
                    }
                default:
                    FeedView()
                }
            }
            .transition(.opacity)

            CustomTabBar(selectedTab: $selectedTab)
        }
        .ignoresSafeArea(.keyboard)
    }
}

struct CustomTabBar: View {
    @Binding var selectedTab: Int

    var body: some View {
        HStack(spacing: 0) {
            TabBarButton(
                icon: "house.fill",
                isSelected: selectedTab == 0,
                action: { withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) { selectedTab = 0 } }
            )

            TabBarButton(
                icon: "map.fill",
                isSelected: selectedTab == 1,
                action: { withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) { selectedTab = 1 } }
            )

            TabBarButton(
                icon: "magnifyingglass",
                isSelected: selectedTab == 2,
                action: { withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) { selectedTab = 2 } }
            )

            TabBarButton(
                icon: "person.fill",
                isSelected: selectedTab == 3,
                action: { withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) { selectedTab = 3 } }
            )
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(
            Capsule()
                .fill(Material.regular)
                .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 4)
        )
        .overlay(
            Capsule()
                .strokeBorder(Color.primary.opacity(0.05), lineWidth: 1)
        )
        .padding(.horizontal, 24)
        .padding(.bottom, 8)
    }
}

struct TabBarButton: View {
    let icon: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 20, weight: .medium))
                .foregroundColor(isSelected ? .primary : .secondary)
                .frame(maxWidth: .infinity)
                .frame(height: 44)
                .background(
                    Capsule()
                        .fill(isSelected ? Color.blue.opacity(0.15) : Color.clear)
                )
                .scaleEffect(isSelected ? 1.05 : 1.0)
        }
    }
}

#Preview {
    MainTabView()
}
