//
//  InterestSelectionView.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI

struct InterestSelectionView: View {
    @Binding var showOnboarding: Bool
    @State private var selectedInterests: Set<String> = []

    let interests = [
        ("Food & Dining", "fork.knife", Color(red: 0.95, green: 0.65, blue: 0.45)),
        ("Nightlife", "moon.stars.fill", Color(red: 0.45, green: 0.35, blue: 0.65)),
        ("Music & Concerts", "music.note", Color(red: 0.95, green: 0.75, blue: 0.25)),
        ("Art & Culture", "paintbrush.fill", Color(red: 0.65, green: 0.55, blue: 0.75)),
        ("Coffee & Cafes", "cup.and.saucer.fill", Color(red: 0.85, green: 0.70, blue: 0.55)),
        ("Outdoor & Nature", "leaf.fill", Color(red: 0.45, green: 0.75, blue: 0.55)),
        ("Sports & Fitness", "figure.run", Color(red: 0.55, green: 0.75, blue: 0.95)),
        ("Shopping", "bag.fill", Color(red: 0.95, green: 0.45, blue: 0.65)),
        ("Movies & Theater", "film.fill", Color(red: 0.85, green: 0.35, blue: 0.45)),
        ("Events & Festivals", "sparkles", Color(red: 0.95, green: 0.75, blue: 0.45))
    ]

    var body: some View {
        VStack(spacing: 0) {
            // Header
            VStack(spacing: 12) {
                Text("What are you into?")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.primary)

                Text("Choose at least 3 interests to personalize your feed")
                    .font(.system(size: 16))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            .padding(.top, 60)
            .padding(.bottom, 40)

            // Interests grid
            ScrollView {
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                    ForEach(interests, id: \.0) { interest in
                        InterestCard(
                            title: interest.0,
                            icon: interest.1,
                            color: interest.2,
                            isSelected: selectedInterests.contains(interest.0)
                        ) {
                            HapticManager.shared.selection()
                            withAnimation(.spring(response: 0.3)) {
                                if selectedInterests.contains(interest.0) {
                                    selectedInterests.remove(interest.0)
                                } else {
                                    selectedInterests.insert(interest.0)
                                }
                            }
                        }
                    }
                }
                .padding()
            }

            // Continue button
            Button(action: {
                HapticManager.shared.success()
                withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                    showOnboarding = false
                }
            }) {
                Text("Continue")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        RoundedRectangle(cornerRadius: 14)
                            .fill(selectedInterests.count >= 3 ? Color.blue : Color.gray)
                    )
            }
            .disabled(selectedInterests.count < 3)
            .padding()
        }
        .background(Color(.systemGroupedBackground))
    }
}

struct InterestCard: View {
    let title: String
    let icon: String
    let color: Color
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [color, color.opacity(0.8)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 60, height: 60)

                    Image(systemName: icon)
                        .font(.system(size: 28))
                        .foregroundColor(.white)
                }

                Text(title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.primary)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .frame(height: 36)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(.systemBackground))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(isSelected ? color : Color.clear, lineWidth: 3)
                    )
                    .shadow(color: isSelected ? color.opacity(0.3) : .black.opacity(0.05), radius: isSelected ? 8 : 4, x: 0, y: 2)
            )
        }
        .scaleEffect(isSelected ? 1.05 : 1.0)
    }
}

#Preview {
    InterestSelectionView(showOnboarding: .constant(true))
}
