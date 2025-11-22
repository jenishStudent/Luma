//
//  CommentsView.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import SwiftUI

struct CommentsView: View {
    let post: Post
    @Environment(\.dismiss) var dismiss
    @State private var commentText = ""
    @State private var comments: [Comment] = []
    @FocusState private var isCommentFieldFocused: Bool

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(comments) { comment in
                            CommentRow(comment: comment)
                        }
                    }
                    .padding()
                }

                Divider()

                // Comment input
                HStack(spacing: 12) {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [.purple, .pink],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 36, height: 36)

                        Image(systemName: MockDataService.shared.currentUser.profileImage)
                            .font(.system(size: 18))
                            .foregroundColor(.white)
                    }

                    TextField("Add a comment...", text: $commentText)
                        .focused($isCommentFieldFocused)
                        .textFieldStyle(.plain)
                        .padding(.vertical, 10)

                    if !commentText.isEmpty {
                        Button(action: postComment) {
                            Text("Post")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(.blue)
                        }
                    }
                }
                .padding()
                .background(Color(.systemBackground))
            }
            .navigationTitle("Comments")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.primary)
                    }
                }
            }
            .onAppear {
                loadComments()
            }
        }
    }

    private func loadComments() {
        // Mock comments
        let users = MockDataService.shared.suggestedUsers
        comments = [
            Comment(user: users[0], content: "This place looks amazing! 😍", timestamp: Date().addingTimeInterval(-3600), likes: 12),
            Comment(user: users[1], content: "I was just there last week, so good!", timestamp: Date().addingTimeInterval(-7200), likes: 8),
            Comment(user: users[2], content: "Adding this to my list 📝", timestamp: Date().addingTimeInterval(-10800), likes: 5),
            Comment(user: users[3], content: "The vibes there are unmatched", timestamp: Date().addingTimeInterval(-14400), likes: 15)
        ]
    }

    private func postComment() {
        guard !commentText.isEmpty else { return }

        HapticManager.shared.success()

        let newComment = Comment(
            user: MockDataService.shared.currentUser,
            content: commentText,
            timestamp: Date()
        )

        withAnimation {
            comments.insert(newComment, at: 0)
        }

        commentText = ""
        isCommentFieldFocused = false
    }
}

struct CommentRow: View {
    let comment: Comment
    @State private var isLiked = false

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [.purple, .pink],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 36, height: 36)

                Image(systemName: comment.user.profileImage)
                    .font(.system(size: 18))
                    .foregroundColor(.white)
            }

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(comment.user.name)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.primary)

                    if comment.user.isVerified {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: 12))
                            .foregroundColor(.blue)
                    }

                    Text(comment.timeAgo)
                        .font(.system(size: 12))
                        .foregroundColor(.secondary)
                }

                Text(comment.content)
                    .font(.system(size: 14))
                    .foregroundColor(.primary)

                if comment.likes > 0 {
                    Text("\(comment.likes) like\(comment.likes == 1 ? "" : "s")")
                        .font(.system(size: 12))
                        .foregroundColor(.secondary)
                }
            }

            Spacer()

            Button(action: {
                HapticManager.shared.lightImpact()
                withAnimation(.spring(response: 0.3)) {
                    isLiked.toggle()
                }
            }) {
                Image(systemName: isLiked ? "heart.fill" : "heart")
                    .font(.system(size: 14))
                    .foregroundColor(isLiked ? .red : .secondary)
            }
        }
    }
}

#Preview {
    CommentsView(post: MockDataService.shared.posts[0])
}
