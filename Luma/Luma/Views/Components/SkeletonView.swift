//
//  SkeletonView.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI

struct SkeletonView: View {
    @State private var isAnimating = false

    var body: some View {
        GeometryReader { geometry in
            Rectangle()
                .fill(
                    LinearGradient(
                        colors: [
                            Color(.systemGray5),
                            Color(.systemGray6),
                            Color(.systemGray5)
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .mask(
                    Rectangle()
                        .fill(
                            LinearGradient(
                                colors: [.clear, .white, .clear],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .rotationEffect(.degrees(70))
                        .offset(x: isAnimating ? geometry.size.width * 2 : -geometry.size.width * 2)
                )
        }
        .onAppear {
            withAnimation(.linear(duration: 1.5).repeatForever(autoreverses: false)) {
                isAnimating = true
            }
        }
    }
}

struct SkeletonPostCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // User header
            HStack(spacing: 12) {
                Circle()
                    .fill(Color(.systemGray6))
                    .frame(width: 42, height: 42)
                    .overlay(SkeletonView())
                    .clipShape(Circle())

                VStack(alignment: .leading, spacing: 4) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color(.systemGray6))
                        .frame(width: 120, height: 14)
                        .overlay(SkeletonView())

                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color(.systemGray6))
                        .frame(width: 80, height: 12)
                        .overlay(SkeletonView())
                }

                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)

            // Image
            Rectangle()
                .fill(Color(.systemGray6))
                .frame(height: 280)
                .overlay(SkeletonView())

            // Interaction bar
            HStack(spacing: 20) {
                ForEach(0..<3) { _ in
                    HStack(spacing: 6) {
                        Circle()
                            .fill(Color(.systemGray6))
                            .frame(width: 22, height: 22)
                            .overlay(SkeletonView())
                            .clipShape(Circle())

                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color(.systemGray6))
                            .frame(width: 30, height: 14)
                            .overlay(SkeletonView())
                    }
                }
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)

            // Content
            VStack(alignment: .leading, spacing: 8) {
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color(.systemGray6))
                    .frame(height: 14)
                    .overlay(SkeletonView())

                RoundedRectangle(cornerRadius: 4)
                    .fill(Color(.systemGray6))
                    .frame(width: 200, height: 14)
                    .overlay(SkeletonView())
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 16)
        }
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
    }
}

struct SkeletonVenueCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Rectangle()
                .fill(Color(.systemGray6))
                .frame(height: 160)
                .overlay(SkeletonView())

            VStack(alignment: .leading, spacing: 12) {
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color(.systemGray6))
                    .frame(width: 150, height: 20)
                    .overlay(SkeletonView())

                RoundedRectangle(cornerRadius: 4)
                    .fill(Color(.systemGray6))
                    .frame(width: 100, height: 14)
                    .overlay(SkeletonView())

                RoundedRectangle(cornerRadius: 4)
                    .fill(Color(.systemGray6))
                    .frame(height: 14)
                    .overlay(SkeletonView())
            }
            .padding(16)
        }
        .background(Color(.systemBackground))
        .cornerRadius(16)
    }
}
