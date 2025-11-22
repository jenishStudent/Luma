//
//  PostCard.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI

struct PostCard: View {
    let post: Post
    let onLike: () -> Void
    let onUserTap: () -> Void
    @State private var isLiked: Bool = false
    @State private var showShareSheet = false
    @State private var showHeartAnimation = false
    @State private var isSaved = false
    @State private var showComments = false

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            userHeader

            ZStack {
                if !post.media.isEmpty {
                    postMedia
                } else if !post.images.isEmpty {
                    postImage
                }

                // Double-tap heart animation
                if showHeartAnimation {
                    Image(systemName: "heart.fill")
                        .font(.system(size: 100))
                        .foregroundColor(.white)
                        .shadow(color: .black.opacity(0.3), radius: 10)
                        .scaleEffect(showHeartAnimation ? 1.0 : 0.5)
                        .opacity(showHeartAnimation ? 0.0 : 1.0)
                }
            }
            .onTapGesture(count: 2) {
                handleDoubleTap()
            }

            interactionBar
            postContent
        }
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .onAppear {
            isLiked = post.isLiked
        }
        .sheet(isPresented: $showShareSheet) {
            ShareSheet(items: [shareText])
        }
        .sheet(isPresented: $showComments) {
            CommentsView(post: post)
        }
    }

    private func handleDoubleTap() {
        if !isLiked {
            HapticManager.shared.mediumImpact()
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                isLiked = true
                onLike()
            }

            withAnimation(.easeOut(duration: 0.5)) {
                showHeartAnimation = true
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                showHeartAnimation = false
            }
        }
    }

    private var shareText: String {
        var text = "\(post.user.name) (@\(post.user.username)): \(post.content)"
        if let venue = post.venue {
            text += "\n\nAt: \(venue.name)"
        }
        text += "\n\nShared via Luma"
        return text
    }

    private var postMedia: some View {
        ZStack(alignment: .bottomLeading) {
            if let media = post.media.first {
                if media.type == .video {
                    VideoPlayerView(url: media.url, thumbnailUrl: media.thumbnailUrl)
                } else {
                    // Image
                    if media.url.starts(with: "http") {
                        AsyncImage(url: URL(string: media.url)) { phase in
                            switch phase {
                            case .empty:
                                placeholderImage
                            case .success(let image):
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(height: 280)
                                    .clipped()
                            case .failure:
                                placeholderImage
                            @unknown default:
                                placeholderImage
                            }
                        }
                        .frame(height: 280)
                        .clipped()
                    } else {
                        placeholderImage
                    }
                }
            }

            // Venue tag overlay
            if let venue = post.venue {
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Image(systemName: "mappin.circle.fill")
                            .font(.system(size: 14))
                        Text(venue.name)
                            .font(.system(size: 14, weight: .medium))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(
                        Capsule()
                            .fill(.black.opacity(0.7))
                            .overlay(
                                Capsule()
                                    .stroke(.white.opacity(0.3), lineWidth: 1)
                            )
                    )
                    .shadow(color: .black.opacity(0.3), radius: 8, x: 0, y: 2)
                }
                .padding(16)
            }
        }
    }

    private var userHeader: some View {
        HStack(spacing: 12) {
            Button(action: onUserTap) {
                HStack(spacing: 10) {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [.purple, .pink],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 42, height: 42)

                        Image(systemName: post.user.profileImage)
                            .font(.system(size: 20))
                            .foregroundColor(.white)
                    }

                    VStack(alignment: .leading, spacing: 2) {
                        HStack(spacing: 4) {
                            Text(post.user.name)
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(.primary)

                            if post.user.isVerified {
                                Image(systemName: "checkmark.seal.fill")
                                    .font(.system(size: 12))
                                    .foregroundColor(.blue)
                            }
                        }

                        Text("@\(post.user.username)")
                            .font(.system(size: 13))
                            .foregroundColor(.secondary)
                    }
                }
            }

            Spacer()

            Button(action: {}) {
                Image(systemName: "ellipsis")
                    .font(.system(size: 18))
                    .foregroundColor(.primary)
                    .rotationEffect(.degrees(90))
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }

    private var postImage: some View {
        ZStack(alignment: .bottomLeading) {
            if !post.images.isEmpty, let imageUrl = post.images.first {
                if imageUrl.starts(with: "http") {
                    // Remote image
                    AsyncImage(url: URL(string: imageUrl)) { phase in
                        switch phase {
                        case .empty:
                            placeholderImage
                        case .success(let image):
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(height: 280)
                                .clipped()
                        case .failure:
                            placeholderImage
                        @unknown default:
                            placeholderImage
                        }
                    }
                    .frame(height: 280)
                    .clipped()
                } else {
                    // Fallback to gradient
                    placeholderImage
                }
            } else {
                placeholderImage
            }

            // Venue tag overlay
            if let venue = post.venue {
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Image(systemName: "mappin.circle.fill")
                            .font(.system(size: 14))
                        Text(venue.name)
                            .font(.system(size: 14, weight: .medium))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(
                        Capsule()
                            .fill(.black.opacity(0.7))
                            .overlay(
                                Capsule()
                                    .stroke(.white.opacity(0.3), lineWidth: 1)
                            )
                    )
                    .shadow(color: .black.opacity(0.3), radius: 8, x: 0, y: 2)
                }
                .padding(16)
            }
        }
    }

    private var placeholderImage: some View {
        let colors = getImageColors()
        return ZStack {
            Rectangle()
                .fill(
                    LinearGradient(
                        colors: colors,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(height: 280)

            // Add decorative icon overlay
            if let venue = post.venue, let iconName = getVenueIcon(for: venue) {
                Image(systemName: iconName)
                    .font(.system(size: 80, weight: .thin))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.white.opacity(0.15), .white.opacity(0.05)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .offset(x: 30, y: -20)
            }

            ProgressView()
                .tint(.white)
        }
    }

    private func getImageColors() -> [Color] {
        // Create varied gradients based on venue category or post ID
        if let venue = post.venue {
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
        } else {
            // Random gradient for posts without venues
            let seed = abs(post.id.hashValue)
            let hue1 = Double(seed % 360) / 360.0
            let hue2 = Double((seed + 60) % 360) / 360.0
            return [
                Color(hue: hue1, saturation: 0.6, brightness: 0.8),
                Color(hue: hue2, saturation: 0.7, brightness: 0.7)
            ]
        }
    }

    private func getVenueIcon(for venue: Venue) -> String? {
        switch venue.category {
        case .restaurant:
            return "fork.knife"
        case .bar:
            return "wineglass"
        case .cafe:
            return "cup.and.saucer"
        case .club:
            return "music.note"
        case .park:
            return "leaf"
        case .museum:
            return "building.columns"
        case .theater:
            return "film"
        case .concert:
            return "music.mic"
        case .event:
            return "calendar"
        case .other:
            return "star"
        }
    }

    private var interactionBar: some View {
        HStack(spacing: 20) {
            Button(action: {
                HapticManager.shared.mediumImpact()
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                    isLiked.toggle()
                    onLike()
                }
            }) {
                HStack(spacing: 6) {
                    Image(systemName: isLiked ? "heart.fill" : "heart")
                        .font(.system(size: 22))
                        .foregroundColor(isLiked ? .red : .primary)
                        .scaleEffect(isLiked ? 1.1 : 1.0)

                    Text("\(post.likes)")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.secondary)
                }
            }

            Button(action: {
                HapticManager.shared.lightImpact()
                showComments = true
            }) {
                HStack(spacing: 6) {
                    Image(systemName: "bubble.right")
                        .font(.system(size: 22))
                        .foregroundColor(.primary)

                    Text("\(post.comments)")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.secondary)
                }
            }

            Button(action: {
                HapticManager.shared.lightImpact()
                showShareSheet = true
            }) {
                HStack(spacing: 6) {
                    Image(systemName: "paperplane")
                        .font(.system(size: 22))
                        .foregroundColor(.primary)

                    Text("\(post.shares)")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.secondary)
                }
            }

            Spacer()

            Button(action: {
                HapticManager.shared.lightImpact()
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                    isSaved.toggle()
                }
            }) {
                Image(systemName: isSaved ? "bookmark.fill" : "bookmark")
                    .font(.system(size: 22))
                    .foregroundColor(isSaved ? .blue : .primary)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }

    private var postContent: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(post.content)
                .font(.system(size: 15))
                .foregroundColor(.primary)
                .lineLimit(3)

            if !post.hashtags.isEmpty {
                Text(post.hashtags.map { "#\($0)" }.joined(separator: " "))
                    .font(.system(size: 14))
                    .foregroundColor(.blue)
            }

            Text(post.timeAgo)
                .font(.system(size: 12))
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 16)
        .padding(.bottom, 16)
    }
}
