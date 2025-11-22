//
//  StoryView.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI
import AVKit

struct StoryView: View {
    let stories: [Story]
    @Binding var isPresented: Bool
    @State private var currentIndex = 0
    @State private var progress: Double = 0
    @State private var timer: Timer?

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            if currentIndex < stories.count {
                let story = stories[currentIndex]

                // Story content
                if story.mediaType == .image {
                    AsyncImage(url: URL(string: story.mediaUrl)) { phase in
                        switch phase {
                        case .success(let image):
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                        default:
                            ProgressView()
                                .tint(.white)
                        }
                    }
                } else {
                    VideoPlayer(player: AVPlayer(url: URL(string: story.mediaUrl)!))
                        .ignoresSafeArea()
                }

                VStack {
                    // Progress bars
                    HStack(spacing: 4) {
                        ForEach(stories.indices, id: \.self) { index in
                            GeometryReader { geometry in
                                Rectangle()
                                    .fill(Color.white.opacity(0.3))
                                    .overlay(
                                        Rectangle()
                                            .fill(Color.white)
                                            .frame(width: index == currentIndex ? geometry.size.width * progress : (index < currentIndex ? geometry.size.width : 0))
                                        , alignment: .leading
                                    )
                            }
                            .frame(height: 3)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 50)

                    // Venue info
                    HStack(spacing: 12) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: getVenueGradient(for: story.venue.category),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 44, height: 44)

                            Image(systemName: story.venue.category.icon)
                                .font(.system(size: 20))
                                .foregroundColor(.white)
                        }

                        VStack(alignment: .leading, spacing: 2) {
                            Text(story.venue.name)
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.white)

                            Text(story.timeAgo)
                                .font(.system(size: 12))
                                .foregroundColor(.white.opacity(0.8))
                        }

                        Spacer()

                        Button(action: {
                            HapticManager.shared.lightImpact()
                            isPresented = false
                        }) {
                            Image(systemName: "xmark")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                                .padding(8)
                                .background(Circle().fill(Color.black.opacity(0.3)))
                        }
                    }
                    .padding()

                    Spacer()
                }
            }
        }
        .onAppear {
            startTimer()
        }
        .onDisappear {
            stopTimer()
        }
        .gesture(
            DragGesture(minimumDistance: 0)
                .onEnded { value in
                    if value.translation.width < -100 {
                        nextStory()
                    } else if value.translation.width > 100 {
                        previousStory()
                    } else if value.translation.height > 100 {
                        isPresented = false
                    }
                }
        )
    }

    private func startTimer() {
        guard currentIndex < stories.count else { return }
        let story = stories[currentIndex]

        timer = Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { _ in
            progress += 0.05 / story.duration

            if progress >= 1.0 {
                nextStory()
            }
        }
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }

    private func nextStory() {
        HapticManager.shared.selection()
        if currentIndex < stories.count - 1 {
            currentIndex += 1
            progress = 0
            stopTimer()
            startTimer()
        } else {
            isPresented = false
        }
    }

    private func previousStory() {
        HapticManager.shared.selection()
        if currentIndex > 0 {
            currentIndex -= 1
            progress = 0
            stopTimer()
            startTimer()
        }
    }

    private func getVenueGradient(for category: VenueCategory) -> [Color] {
        switch category {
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
