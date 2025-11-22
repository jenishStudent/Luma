//
//  ProfileView.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI

struct ProfileView: View {
    @StateObject private var viewModel: ProfileViewModel
    @Environment(\.dismiss) var dismiss
    @State private var selectedTab = 0

    init(user: User) {
        _viewModel = StateObject(wrappedValue: ProfileViewModel(user: user))
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    headerImage
                    profileInfo
                    statsSection
                    actionButtons
                    tabSelection
                    contentGrid
                }
                .padding(.bottom, 80)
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
                        Image(systemName: "ellipsis")
                            .font(.system(size: 18))
                            .foregroundColor(.primary)
                    }
                }
            }
        }
    }

    private var headerImage: some View {
        ZStack(alignment: .bottom) {
            Rectangle()
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 0.3, green: 0.35, blue: 0.3),
                            Color(red: 0.2, green: 0.25, blue: 0.2)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(height: 200)

            ZStack {
                Circle()
                    .fill(Color(.systemBackground))
                    .frame(width: 120, height: 120)

                Circle()
                    .fill(
                        LinearGradient(
                            colors: [.purple, .pink, .orange],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 116, height: 116)

                Image(systemName: viewModel.user.profileImage)
                    .font(.system(size: 50))
                    .foregroundColor(.white)
            }
            .offset(y: 60)
        }
        .padding(.bottom, 60)
    }

    private var profileInfo: some View {
        VStack(spacing: 12) {
            HStack(spacing: 6) {
                Text(viewModel.user.name)
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.primary)

                if viewModel.user.isVerified {
                    Image(systemName: "checkmark.seal.fill")
                        .font(.system(size: 18))
                        .foregroundColor(.blue)
                }
            }

            Text("@\(viewModel.user.username)")
                .font(.system(size: 14))
                .foregroundColor(.secondary)

            Text(viewModel.user.bio)
                .font(.system(size: 15))
                .foregroundColor(.primary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
                .lineSpacing(4)

            if !viewModel.user.interests.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(viewModel.user.interests, id: \.self) { interest in
                            HStack(spacing: 4) {
                                Image(systemName: "sparkle")
                                    .font(.system(size: 10))
                                Text(interest)
                                    .font(.system(size: 13, weight: .medium))
                            }
                            .foregroundColor(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(
                                LinearGradient(
                                    colors: [.purple, .pink],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(20)
                        }
                    }
                    .padding(.horizontal, 32)
                }
            }
        }
        .padding(.top, 8)
    }

    private var statsSection: some View {
        HStack(spacing: 0) {
            StatView(count: formatNumber(viewModel.user.followers), label: "Followers")
            Divider().frame(height: 40)
            StatView(count: formatNumber(viewModel.user.following), label: "Following")
            Divider().frame(height: 40)
            StatView(count: formatNumber(viewModel.user.posts), label: "Posts")
        }
        .padding(.vertical, 20)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .padding(.horizontal, 16)
        .padding(.top, 20)
    }

    private var actionButtons: some View {
        HStack(spacing: 12) {
            Button(action: {
                HapticManager.shared.mediumImpact()
                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                    viewModel.toggleFollow()
                }
            }) {
                Text(viewModel.isFollowing ? "Following" : "Follow")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(viewModel.isFollowing ? .primary : .white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(viewModel.isFollowing ? Color(.systemGray5) : Color.blue)
                    )
            }

            Button(action: {}) {
                Text("Message")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.primary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color(.systemGray5))
                    )
            }

            Button(action: {}) {
                Image(systemName: "chart.bar.fill")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.primary)
                    .frame(width: 50, height: 46)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color(.systemGray5))
                    )
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 16)
    }

    private var tabSelection: some View {
        HStack(spacing: 0) {
            TabButton(icon: "square.grid.3x3.fill", isSelected: selectedTab == 0) {
                selectedTab = 0
            }
            TabButton(icon: "video.fill", isSelected: selectedTab == 1) {
                selectedTab = 1
            }
            TabButton(icon: "heart.fill", isSelected: selectedTab == 2) {
                selectedTab = 2
            }
            TabButton(icon: "bookmark.fill", isSelected: selectedTab == 3) {
                selectedTab = 3
            }
        }
        .padding(.top, 24)
        .background(Color(.systemBackground))
    }

    private var contentGrid: some View {
        LazyVGrid(columns: [
            GridItem(.flexible(), spacing: 2),
            GridItem(.flexible(), spacing: 2),
            GridItem(.flexible(), spacing: 2)
        ], spacing: 2) {
            ForEach(0..<9, id: \.self) { index in
                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: Double.random(in: 0.6...0.9), green: Double.random(in: 0.5...0.8), blue: Double.random(in: 0.4...0.7)),
                                Color(red: Double.random(in: 0.5...0.8), green: Double.random(in: 0.4...0.7), blue: Double.random(in: 0.3...0.6))
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .aspectRatio(1, contentMode: .fit)
            }
        }
        .padding(.top, 1)
    }

    private func formatNumber(_ number: Int) -> String {
        if number >= 1000 {
            return String(format: "%.1fK", Double(number) / 1000.0)
        }
        return "\(number)"
    }
}

struct StatView: View {
    let count: String
    let label: String

    var body: some View {
        VStack(spacing: 4) {
            Text(count)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.primary)

            Text(label)
                .font(.system(size: 13))
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}

struct TabButton: View {
    let icon: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(isSelected ? .primary : .secondary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    Rectangle()
                        .fill(isSelected ? Color.blue.opacity(0.1) : Color.clear)
                )
                .overlay(
                    Rectangle()
                        .fill(isSelected ? Color.blue : Color.clear)
                        .frame(height: 2),
                    alignment: .bottom
                )
        }
    }
}

#Preview {
    ProfileView(user: MockDataService.shared.currentUser)
}
