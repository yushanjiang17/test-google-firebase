//
//  AddPostView.swift
//  test-google-firebase
//
//  Created by Sabrina Jiang on 10/14/25.
//


import SwiftUI
import FirebaseFirestore

struct AddPostView: View {
    @Environment(\.dismiss) var dismiss

    @State private var title = ""
    @State private var content = ""
    @State private var user = ""

    var body: some View {
        NavigationView {
            Form {
                TextField("Title", text: $title)
                TextField("Content", text: $content)
                TextField("User", text: $user)
            }
            .navigationTitle("New Post")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { savePost() }
                        .disabled(title.isEmpty || content.isEmpty)
                }
            }
        }
    }

    private func savePost() {
        let db = Firestore.firestore()
        let newPost = Post(title: title, content: content, user: user, timestamp: Date())

        do {
            _ = try db.collection("posts").addDocument(from: newPost)
            print("✅ Post saved")
            dismiss()
        } catch {
            print("❌ Error saving: \(error.localizedDescription)")
        }
    }
}
