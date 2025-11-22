//
//  VideoPlayerView.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI
import AVKit
import AVFoundation

struct VideoPlayerView: View {
    let url: String
    let thumbnailUrl: String?
    @State private var player: AVPlayer?
    @State private var isPlaying = false
    @State private var showPlayIcon = false

    var body: some View {
        ZStack {
            if let player = player {
                CustomVideoPlayer(player: player)
                    .frame(height: 280)
                    .clipped()
                    .onTapGesture {
                        HapticManager.shared.lightImpact()
                        togglePlayback()
                    }
            } else {
                loadingView
            }

            // Play/Pause indicator (shows briefly on tap)
            if showPlayIcon {
                Image(systemName: isPlaying ? "pause.circle.fill" : "play.circle.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.5), radius: 10, x: 0, y: 2)
                    .transition(.scale.combined(with: .opacity))
            }

            // Sound indicator
            if let player = player, !player.isMuted {
                VStack {
                    HStack {
                        Spacer()
                        Image(systemName: "speaker.wave.2.fill")
                            .font(.system(size: 16))
                            .foregroundColor(.white)
                            .padding(8)
                            .background(Circle().fill(Color.black.opacity(0.6)))
                            .padding()
                    }
                    Spacer()
                }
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

        // Show play/pause icon briefly
        withAnimation(.spring(response: 0.3)) {
            showPlayIcon = true
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            withAnimation(.spring(response: 0.3)) {
                showPlayIcon = false
            }
        }
    }
}

// Custom video player without controls
struct CustomVideoPlayer: UIViewRepresentable {
    let player: AVPlayer

    func makeUIView(context: Context) -> UIView {
        let view = UIView(frame: .zero)
        view.backgroundColor = .black

        let playerLayer = AVPlayerLayer(player: player)
        playerLayer.videoGravity = .resizeAspectFill
        view.layer.addSublayer(playerLayer)

        context.coordinator.playerLayer = playerLayer

        return view
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        if let playerLayer = context.coordinator.playerLayer {
            DispatchQueue.main.async {
                playerLayer.frame = uiView.bounds
            }
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    class Coordinator {
        var playerLayer: AVPlayerLayer?
    }
}
