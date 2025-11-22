//
//  VideoPlayerView.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI
import AVKit

struct VideoPlayerView: View {
    let url: String
    let thumbnailUrl: String?
    @State private var player: AVPlayer?
    @State private var isPlaying = false
    @State private var showControls = true

    var body: some View {
        ZStack {
            if let player = player {
                VideoPlayer(player: player)
                    .frame(height: 280)
                    .onTapGesture {
                        withAnimation {
                            showControls.toggle()
                        }
                    }
            } else {
                loadingView
            }

            // Play/Pause overlay
            if showControls {
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button(action: togglePlayback) {
                            Image(systemName: isPlaying ? "pause.circle.fill" : "play.circle.fill")
                                .font(.system(size: 50))
                                .foregroundColor(.white)
                                .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 2)
                        }
                        Spacer()
                    }
                    Spacer()
                }
                .transition(.opacity)
            }
        }
        .onAppear {
            setupPlayer()
        }
        .onDisappear {
            player?.pause()
        }
    }

    private var loadingView: some View {
        ZStack {
            if let thumbnailUrl = thumbnailUrl {
                AsyncImage(url: URL(string: thumbnailUrl)) { phase in
                    switch phase {
                    case .empty:
                        placeholderGradient
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(height: 280)
                            .clipped()
                    case .failure:
                        placeholderGradient
                    @unknown default:
                        placeholderGradient
                    }
                }
            } else {
                placeholderGradient
            }

            ProgressView()
                .tint(.white)
        }
        .frame(height: 280)
    }

    private var placeholderGradient: some View {
        Rectangle()
            .fill(
                LinearGradient(
                    colors: [
                        Color(red: 0.2, green: 0.2, blue: 0.3),
                        Color(red: 0.1, green: 0.1, blue: 0.2)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .frame(height: 280)
    }

    private func setupPlayer() {
        guard let videoURL = URL(string: url) else { return }
        player = AVPlayer(url: videoURL)

        // Auto-play muted for social media style
        player?.isMuted = true
        player?.play()
        isPlaying = true

        // Hide controls after 2 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            withAnimation {
                showControls = false
            }
        }

        // Loop video
        NotificationCenter.default.addObserver(
            forName: .AVPlayerItemDidPlayToEndTime,
            object: player?.currentItem,
            queue: .main
        ) { _ in
            player?.seek(to: .zero)
            player?.play()
        }
    }

    private func togglePlayback() {
        if isPlaying {
            player?.pause()
        } else {
            player?.play()
        }
        isPlaying.toggle()
    }
}
