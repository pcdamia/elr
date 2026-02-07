//
//  TabbedContentView.swift
//  elr
//
//  Tabbed interface for Comments, News, Guru, Events
//

import SwiftUI

enum ContentTab: String, CaseIterable {
    case comments = "Comments"
    case news = "News"
    case guru = "Guru"
    case events = "Events"
    
    var icon: String {
        switch self {
        case .comments: return "bubble.left.and.bubble.right.fill"
        case .news: return "newspaper.fill"
        case .guru: return "sparkles"
        case .events: return "calendar"
        }
    }
}

struct TabbedContentView: View {
    @State private var selectedTab: ContentTab = .comments
    
    var body: some View {
        VStack(spacing: 0) {
            // Tab selector
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 0) {
                    ForEach(ContentTab.allCases, id: \.self) { tab in
                        TabButton(
                            tab: tab,
                            isSelected: selectedTab == tab
                        ) {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                selectedTab = tab
                            }
                        }
                    }
                }
                .padding(.horizontal, 8)
            }
            .padding(.vertical, 12)
            .background(Color.elrBackground.opacity(0.9))
            
            // Tab content
            TabView(selection: $selectedTab) {
                CommentsView()
                    .tag(ContentTab.comments)
                
                NewsView()
                    .tag(ContentTab.news)
                
                GuruView()
                    .tag(ContentTab.guru)
                
                EventsTabView()
                    .tag(ContentTab.events)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
        }
    }
}

struct TabButton: View {
    let tab: ContentTab
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: tab.icon)
                    .font(.system(size: 14, weight: .semibold))
                
                Text(tab.rawValue)
                    .font(.system(size: 15, weight: isSelected ? .bold : .medium))
            }
            .foregroundColor(isSelected ? .white : .white.opacity(0.6))
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            .background(
                Group {
                    if isSelected {
                        Capsule()
                            .fill(
                                LinearGradient(
                                    colors: [Color.elrBlue, Color.elrBlue.opacity(0.7)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .shadow(color: Color.elrBlue.opacity(0.5), radius: 8, x: 0, y: 4)
                    } else {
                        Capsule()
                            .fill(Color.clear)
                    }
                }
            )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Tab Content Views

struct CommentsView: View {
    @State private var comments: [Comment] = sampleComments
    @State private var newCommentText = ""
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                // Comment input
                HStack(spacing: 12) {
                    TextField("Add a comment...", text: $newCommentText)
                        .textFieldStyle(.plain)
                        .padding(12)
                        .background(Color.white.opacity(0.1))
                        .cornerRadius(12)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                    
                    Button(action: {
                        if !newCommentText.isEmpty {
                            let comment = Comment(
                                author: "You",
                                text: newCommentText,
                                timestamp: Date(),
                                likes: 0
                            )
                            comments.insert(comment, at: 0)
                            newCommentText = ""
                        }
                    }) {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.system(size: 28))
                            .foregroundColor(.elrBlue)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 16)
                
                // Comments list
                ForEach(comments) { comment in
                    CommentRow(comment: comment)
                }
            }
            .padding(.bottom, 16)
        }
        .background(Color.clear)
    }
}

struct CommentRow: View {
    let comment: Comment
    @State private var isLiked = false
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Circle()
                .fill(
                    LinearGradient(
                        colors: [Color.elrBlue, Color.elrGold],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 40, height: 40)
                .overlay(
                    Text(String(comment.author.prefix(1)).uppercased())
                        .font(.headline)
                        .foregroundColor(.white)
                )
            
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(comment.author)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .lineLimit(1)
                    
                    Spacer()
                    
                    Text(comment.timestamp, style: .relative)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.5))
                        .lineLimit(1)
                }
                
                Text(comment.text)
                    .font(.body)
                    .foregroundColor(.white.opacity(0.9))
                    .fixedSize(horizontal: false, vertical: true)
                
                HStack(spacing: 16) {
                    Button(action: {
                        isLiked.toggle()
                    }) {
                        HStack(spacing: 4) {
                            Image(systemName: isLiked ? "heart.fill" : "heart")
                                .foregroundColor(isLiked ? .red : .white.opacity(0.6))
                            Text("\(comment.likes + (isLiked ? 1 : 0))")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.6))
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color.white.opacity(0.05))
        .cornerRadius(12)
    }
}

struct Comment: Identifiable {
    let id = UUID()
    let author: String
    let text: String
    let timestamp: Date
    var likes: Int
}

let sampleComments: [Comment] = [
    Comment(author: "Sarah M.", text: "Love this segment! Keep it up! 🎉", timestamp: Date().addingTimeInterval(-300), likes: 12),
    Comment(author: "Mike T.", text: "Can't wait for the next episode!", timestamp: Date().addingTimeInterval(-600), likes: 8),
    Comment(author: "Emma L.", text: "The discussion about music was amazing!", timestamp: Date().addingTimeInterval(-1200), likes: 15),
]

struct NewsView: View {
    @State private var newsItems: [NewsItem] = sampleNewsItems
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(newsItems) { item in
                    NewsCard(item: item)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 16)
        }
        .background(Color.clear)
    }
}

struct NewsCard: View {
    let item: NewsItem
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            if let imageName = item.imageName {
                Image(imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .frame(height: 180)
                    .clipped()
                    .cornerRadius(12)
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text(item.category.uppercased())
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.elrBlue)
                
                Text(item.title)
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
                
                Text(item.summary)
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.7))
                    .lineLimit(3)
                    .fixedSize(horizontal: false, vertical: true)
                
                Text(item.date, style: .date)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.5))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 4)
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

struct NewsItem: Identifiable {
    let id = UUID()
    let title: String
    let summary: String
    let category: String
    let date: Date
    let imageName: String?
}

let sampleNewsItems: [NewsItem] = [
    NewsItem(
        title: "New Album Release This Friday",
        summary: "The latest album from featured artist drops this week. Pre-order now available.",
        category: "Music",
        date: Date(),
        imageName: "elr"
    ),
    NewsItem(
        title: "Show Reaches 1M Subscribers",
        summary: "Thank you to all our listeners for this incredible milestone!",
        category: "Announcement",
        date: Date().addingTimeInterval(-86400),
        imageName: "laura"
    ),
]

struct GuruView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("Guru Insights")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.top, 20)
                
                Text("Expert advice and insights")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.7))
                
                // Placeholder content
                VStack(spacing: 16) {
                    GuruCard(
                        title: "Music Production Tips",
                        content: "Learn the secrets of professional music production from industry experts."
                    )
                    
                    GuruCard(
                        title: "Artist Interviews",
                        content: "Deep dive conversations with your favorite artists and creators."
                    )
                    
                    GuruCard(
                        title: "Industry News",
                        content: "Stay updated with the latest happenings in the music industry."
                    )
                }
                .padding(.horizontal, 16)
            }
            .padding(.bottom, 20)
        }
        .background(Color.clear)
    }
}

struct GuruCard: View {
    let title: String
    let content: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "sparkles")
                    .foregroundColor(.elrGold)
                    .font(.title3)
                
                Text(title)
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
            }
            
            Text(content)
                .font(.body)
                .foregroundColor(.white.opacity(0.8))
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            LinearGradient(
                colors: [Color.elrBlue.opacity(0.2), Color.elrGold.opacity(0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.elrGold.opacity(0.4), lineWidth: 1)
        )
    }
}

struct EventsTabView: View {
    @State private var events: [Event] = sampleEvents
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(events) { event in
                    EventCard(event: event)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 16)
        }
        .background(Color.clear)
    }
}

struct EventCard: View {
    let event: Event
    
    var body: some View {
        HStack(spacing: 16) {
            VStack(spacing: 4) {
                Text(event.date.formatted(.dateTime.month(.abbreviated)))
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.elrBlue)
                
                Text(event.date.formatted(.dateTime.day()))
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
            }
            .frame(width: 60)
            .padding(.vertical, 12)
            .background(Color.elrBlue.opacity(0.2))
            .cornerRadius(12)
            
            VStack(alignment: .leading, spacing: 8) {
                Text(event.title)
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
                
                Text(event.location)
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.7))
                    .lineLimit(1)
                
                if event.isUpcoming {
                    Button(action: {}) {
                        Text("Get Tickets")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(Color.elrBlue)
                            .cornerRadius(8)
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            Spacer()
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

struct Event: Identifiable {
    let id = UUID()
    let title: String
    let location: String
    let date: Date
    let isUpcoming: Bool
}

let sampleEvents: [Event] = [
    Event(
        title: "Live Show at The Venue",
        location: "New York, NY",
        date: Date().addingTimeInterval(86400 * 7),
        isUpcoming: true
    ),
    Event(
        title: "Meet & Greet",
        location: "Los Angeles, CA",
        date: Date().addingTimeInterval(86400 * 14),
        isUpcoming: true
    ),
]

#Preview {
    TabbedContentView()
        .background(Color.black)
}

