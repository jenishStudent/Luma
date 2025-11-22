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

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    header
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
        }
    }

    private var header: some View {
        HStack {
            Image(systemName: "square.grid.2x2")
                .font(.system(size: 22))
                .foregroundColor(.primary)

            Spacer()

            Text("Babagang")
                .font(.system(size: 20, weight: .semibold))

            Spacer()

            Image(systemName: "bell")
                .font(.system(size: 22))
                .foregroundColor(.primary)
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
