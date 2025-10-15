//
//  ContentView.swift
//  FirebaseTest
//
//  Created by Sabrina on 10/14/25.
//

import SwiftUI
import FirebaseFirestore
import FirebaseAuth

// MARK: - Firestore Model
struct Post: Identifiable, Codable {
    @DocumentID var id: String?
    var title: String
    var content: String
    var user: String
    var timestamp: Date
}

struct ContentView: View {
    @State private var posts: [Post] = []
    @State private var listener: ListenerRegistration?
    @State private var showAddPost = false

    var body: some View {
        NavigationView {
            VStack {
                if posts.isEmpty {
                    Text("No posts yet")
                        .foregroundColor(.gray)
                        .padding()
                } else {
                    List(posts) { post in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(post.title)
                                .font(.headline)
                            Text(post.content)
                                .font(.subheadline)
                            Text("By \(post.user)")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                }
            }
            .navigationTitle("Firebase Posts")
            .toolbar {
                Button(action: { showAddPost = true }) {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                }
            }
            .sheet(isPresented: $showAddPost) {
                AddPostView()
            }
            .onAppear {
                signInAndStart()
            }
            .onDisappear {
                listener?.remove()
            }
        }
    }

    // MARK: - Firebase Sign-In
    private func signInAndStart() {
        if Auth.auth().currentUser == nil {
            Auth.auth().signInAnonymously { _, error in
                if let error = error {
                    print("Auth error: \(error.localizedDescription)")
                } else {
                    print("✅ Signed in anonymously")
                    startListening()
                }
            }
        } else {
            startListening()
        }
    }

    // MARK: - Live Firestore Listener
    private func startListening() {
        let db = Firestore.firestore()
        listener = db.collection("posts")
            .order(by: "timestamp", descending: true)
            .addSnapshotListener { snapshot, error in
                if let error = error {
                    print("Error: \(error.localizedDescription)")
                    return
                }

                posts = snapshot?.documents.compactMap { doc in
                    try? doc.data(as: Post.self)
                } ?? []
                print("📥 Loaded \(posts.count) posts")
            }
    }
}
