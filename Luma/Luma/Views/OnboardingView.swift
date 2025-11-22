//
//  OnboardingView.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI

struct OnboardingView: View {
    @Binding var showOnboarding: Bool
    @State private var isAnimating = false
    @State private var showInterestSelection = false

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.82, green: 0.64, blue: 0.42),
                    Color(red: 0.75, green: 0.58, blue: 0.38)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                VStack(alignment: .leading, spacing: 8) {
                    Text("Join Socials")
                        .font(.system(size: 48, weight: .semibold))
                        .foregroundColor(.white)

                    Text("Network")
                        .font(.system(size: 48, weight: .semibold))
                        .foregroundColor(.white)

                    Text("for Amplify")
                        .font(.system(size: 48, weight: .semibold))
                        .foregroundColor(.white)

                    Text("in your")
                        .font(.system(size: 48, weight: .semibold))
                        .foregroundColor(.white)

                    Text("life.")
                        .font(.system(size: 48, weight: .semibold))
                        .foregroundColor(.white)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 32)
                .opacity(isAnimating ? 1 : 0)
                .offset(y: isAnimating ? 0 : 20)

                Spacer()

                Image(systemName: "person.2.circle.fill")
                    .font(.system(size: 180))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.white.opacity(0.9), .white.opacity(0.7)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .padding(.bottom, 60)
                    .scaleEffect(isAnimating ? 1 : 0.8)
                    .opacity(isAnimating ? 1 : 0)

                Button(action: {
                    HapticManager.shared.mediumImpact()
                    withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                        showInterestSelection = true
                    }
                }) {
                    HStack(spacing: 12) {
                        Image(systemName: "lock.open.fill")
                            .font(.system(size: 16, weight: .semibold))

                        Text("Lets Started")
                            .font(.system(size: 17, weight: .semibold))

                        Image(systemName: "chevron.right")
                            .font(.system(size: 14, weight: .bold))
                        Image(systemName: "chevron.right")
                            .font(.system(size: 14, weight: .bold))
                            .offset(x: -8)
                    }
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(
                        Capsule()
                            .fill(.white.opacity(0.95))
                    )
                    .shadow(color: .black.opacity(0.15), radius: 15, x: 0, y: 5)
                }
                .padding(.horizontal, 32)
                .padding(.bottom, 50)
                .opacity(isAnimating ? 1 : 0)
                .offset(y: isAnimating ? 0 : 20)
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.8)) {
                isAnimating = true
            }
        }
        .fullScreenCover(isPresented: $showInterestSelection) {
            InterestSelectionView(showOnboarding: $showOnboarding)
        }
    }
}

#Preview {
    OnboardingView(showOnboarding: .constant(true))
}
