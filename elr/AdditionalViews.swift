//
//  AdditionalViews.swift
//  elr
//
//  News, Photos, and Wall views
//

import SwiftUI

// MARK: - News View (Full Screen)

struct NewsFullView: View {
    @State private var newsItems: [NewsItem] = sampleNewsItems
    
    var body: some View {
        ZStack {
            MusicBackground().ignoresSafeArea()
            
            ScrollView {
                LazyVStack(spacing: 20) {
                    ForEach(newsItems) { item in
                        NewsCard(item: item)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 20)
            }
        }
        .navigationTitle("News")
        .navigationBarTitleDisplayMode(.large)
    }
}

// MARK: - Photos View

struct PhotosView: View {
    @State private var photos: [PhotoItem] = samplePhotos
    
    let columns = [
        GridItem(.flexible(), spacing: 8),
        GridItem(.flexible(), spacing: 8),
        GridItem(.flexible(), spacing: 8)
    ]
    
    var body: some View {
        ZStack {
            MusicBackground().ignoresSafeArea()
            
            ScrollView {
                LazyVGrid(columns: columns, spacing: 8) {
                    ForEach(photos) { photo in
                        PhotoThumbnail(photo: photo)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 20)
            }
        }
        .navigationTitle("Photos")
        .navigationBarTitleDisplayMode(.large)
    }
}

struct PhotoThumbnail: View {
    let photo: PhotoItem
    @State private var isPresented = false
    
    var body: some View {
        GeometryReader { geometry in
            Button(action: {
                isPresented = true
            }) {
                Image(photo.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: geometry.size.width, height: geometry.size.width)
                    .clipped()
                    .cornerRadius(8)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.elrBlue.opacity(0.3), lineWidth: 1)
                    )
            }
            .buttonStyle(.plain)
            .sheet(isPresented: $isPresented) {
                PhotoDetailView(photo: photo)
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }
}

struct PhotoDetailView: View {
    let photo: PhotoItem
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack {
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title2)
                            .foregroundColor(.white)
                    }
                    Spacer()
                }
                .padding()
                
                Image(photo.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                VStack(alignment: .leading, spacing: 8) {
                    Text(photo.title)
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    Text(photo.caption)
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.7))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
            }
        }
    }
}

struct PhotoItem: Identifiable {
    let id = UUID()
    let imageName: String
    let title: String
    let caption: String
}

let samplePhotos: [PhotoItem] = [
    PhotoItem(imageName: "ebro", title: "Studio Session", caption: "Behind the scenes"),
    PhotoItem(imageName: "laura", title: "Live Performance", caption: "On stage"),
    PhotoItem(imageName: "rosenberg", title: "Interview", caption: "In conversation"),
    PhotoItem(imageName: "elr", title: "Event", caption: "Community gathering"),
    PhotoItem(imageName: "elr_events", title: "Show", caption: "Morning show setup"),
]

// MARK: - Wall View (User Posts)

struct WallView: View {
    @State private var posts: [WallPost] = sampleWallPosts
    @State private var newPostText = ""
    @State private var showPostComposer = false
    
    var body: some View {
        ZStack {
            MusicBackground().ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Post composer button
                Button(action: {
                    showPostComposer = true
                }) {
                    HStack {
                        Image(systemName: "square.and.pencil")
                        Text("What's on your mind?")
                            .foregroundColor(.white.opacity(0.7))
                        Spacer()
                    }
                    .padding()
                    .background(Color.white.opacity(0.1))
                    .cornerRadius(12)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)
                }
                .buttonStyle(.plain)
                
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(posts) { post in
                            WallPostCard(post: post)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 16)
                }
            }
        }
        .navigationTitle("Wall")
        .navigationBarTitleDisplayMode(.large)
        .sheet(isPresented: $showPostComposer) {
            PostComposerView(posts: $posts)
        }
    }
}

struct WallPostCard: View {
    let post: WallPost
    @State private var isLiked = false
    @State private var likeCount: Int
    
    init(post: WallPost) {
        self.post = post
        _likeCount = State(initialValue: post.likes)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Author header
            HStack(spacing: 12) {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color.elrBlue, Color.elrGold],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 44, height: 44)
                    .overlay(
                        Text(String(post.author.prefix(1)).uppercased())
                            .font(.headline)
                            .foregroundColor(.white)
                    )
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(post.author)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .lineLimit(1)
                    
                    Text(post.timestamp, style: .relative)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.5))
                        .lineLimit(1)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
                Spacer()
            }
            
            // Post content
            Text(post.content)
                .font(.body)
                .foregroundColor(.white.opacity(0.9))
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            // Post image if available
            if let imageName = post.imageName {
                Image(imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .frame(height: 200)
                    .clipped()
                    .cornerRadius(12)
            }
            
            // Actions
            HStack(spacing: 24) {
                Button(action: {
                    isLiked.toggle()
                    likeCount += isLiked ? 1 : -1
                }) {
                    HStack(spacing: 6) {
                        Image(systemName: isLiked ? "heart.fill" : "heart")
                            .foregroundColor(isLiked ? .red : .white.opacity(0.6))
                        Text("\(likeCount)")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.6))
                    }
                }
                .buttonStyle(.plain)
                
                Button(action: {}) {
                    HStack(spacing: 6) {
                        Image(systemName: "bubble.right")
                            .foregroundColor(.white.opacity(0.6))
                        Text("\(post.comments)")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.6))
                    }
                }
                .buttonStyle(.plain)
                
                Spacer()
                
                Button(action: {}) {
                    Image(systemName: "square.and.arrow.up")
                        .foregroundColor(.white.opacity(0.6))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity)
        .background(Color.white.opacity(0.05))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.elrBlue.opacity(0.3), lineWidth: 1)
        )
    }
}

struct PostComposerView: View {
    @Binding var posts: [WallPost]
    @Environment(\.dismiss) var dismiss
    @State private var postText = ""
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.elrBackground.ignoresSafeArea()
                
                VStack(spacing: 20) {
                    TextEditor(text: $postText)
                        .padding()
                        .background(Color.white.opacity(0.1))
                        .cornerRadius(12)
                        .foregroundColor(.white)
                        .frame(height: 200)
                    
                    Spacer()
                }
                .padding()
            }
            .navigationTitle("New Post")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(.white)
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Post") {
                        if !postText.isEmpty {
                            let newPost = WallPost(
                                author: "You",
                                content: postText,
                                timestamp: Date(),
                                likes: 0,
                                comments: 0
                            )
                            posts.insert(newPost, at: 0)
                            dismiss()
                        }
                    }
                    .foregroundColor(.elrBlue)
                    .fontWeight(.semibold)
                }
            }
        }
    }
}

struct WallPost: Identifiable {
    let id = UUID()
    let author: String
    let content: String
    let timestamp: Date
    var likes: Int
    var comments: Int
    let imageName: String?
    
    init(author: String, content: String, timestamp: Date, likes: Int, comments: Int, imageName: String? = nil) {
        self.author = author
        self.content = content
        self.timestamp = timestamp
        self.likes = likes
        self.comments = comments
        self.imageName = imageName
    }
}

let sampleWallPosts: [WallPost] = [
    WallPost(
        author: "MusicLover23",
        content: "Just listened to the latest episode. The interview was incredible! 🎵",
        timestamp: Date().addingTimeInterval(-3600),
        likes: 24,
        comments: 5,
        imageName: "elr"
    ),
    WallPost(
        author: "PodcastFan",
        content: "Can't wait for the next live show! Who else is going?",
        timestamp: Date().addingTimeInterval(-7200),
        likes: 18,
        comments: 8
    ),
    WallPost(
        author: "MorningShow",
        content: "Thanks for tuning in today! Don't forget to check out our new segment.",
        timestamp: Date().addingTimeInterval(-10800),
        likes: 45,
        comments: 12,
        imageName: "laura"
    ),
]

#Preview {
    NavigationStack {
        WallView()
    }
}

