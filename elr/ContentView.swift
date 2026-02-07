import SwiftUI
import SwiftData

extension Color {
    static let elrGold = Color(red: 1.0, green: 0.84, blue: 0.0) // #FFD700
    static let elrBlue = Color(red: 0.0, green: 0.75, blue: 1.0) // #00BFFF
    static let elrGlow = Color(red: 0.0, green: 0.75, blue: 1.0) // Use electric blue for glow
    static let elrBackground = Color.black
}

// MARK: - App Entry
struct ContentView: View {
    var body: some View {
            TabView {
                Tab("Home", systemImage: "house") {
                    ZStack{
                        MusicBackground()
                        RootView()
                    }.ignoresSafeArea()
                }
                Tab("Live", systemImage: "video.badge.waveform.fill") {
                    ZStack{
                        MusicBackground()
                        LiveStreamView()
                    }.ignoresSafeArea()
                }
                Tab("Segments", systemImage: "person.3.fill"){
                    ZStack{
                        MusicBackground()
                        SegmentsView()
                    }.ignoresSafeArea()
                }
                Tab("More", systemImage: "ellipsis.circle.fill"){
                    ZStack{
                        MusicBackground()
                        MoreView()
                    }.ignoresSafeArea()
                }
           
            }.tint(Color(.label))
    }
}
// MARK: - Root

struct Demo: View{
    var body: some View {
        HomeCardsSection()
    }
}
struct RootView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                MediaPlayerBar()
                HomeView()
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct MediaPlayerBar: View {
    var body: some View {
        HStack {
            Image(systemName: "play.fill")
                .foregroundColor(.elrBlue)
            Text("Now Playing: ...")
                .foregroundColor(.white)
                .fontWeight(.bold)
        }
        .padding()
        .background(.ultraThinMaterial)
        .clipShape(Capsule())
    }
}

// MARK: - Home

struct HomeView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image("logos/elr_logo_small_tp")
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity, maxHeight: 150)
            
            HomeCardsSection()
        }
        .padding(.horizontal, 16)
        .padding(.bottom, 24)
        .toolbar {
            ToolbarItem(placement: .principal) {
                HStack(spacing: 10) {
                    Image(systemName: "waveform")
                        .font(.headline)
                    Text("Morning Show")
                        .font(.headline)
                        .fontWeight(.semibold)
                }
                .foregroundColor(.white)
            }
        }
    }
}

// MARK: - Music Background (subtle)

struct MusicBackground: View {
    var body: some View {
        ZStack {
            Color.elrBackground
            
            LinearGradient(
                colors: [
                    Color.elrBlue,
                    Color.elrGold
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .opacity(0.3)
            
            Image("logos/elr_background")
                .resizable()
                .scaledToFill()
                .opacity(0.4)
                .clipped()
            
            RadialGradient(
                colors: [
                    Color.elrBlue.opacity(0.15),
                    Color.clear
                ],
                center: .topTrailing,
                startRadius: 50,
                endRadius: 250
            )
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Home Cards

struct HomeCardsSection: View {
    private let cards: [HomeCard] = [
        HomeCard(
            title: "Live",
            subtitle: "Tune in now",
            icon: "dot.radiowaves.left.and.right",
            destination: AnyView(LiveView()),
            image: "ebro"
        ),
        HomeCard(
            title: "Past Shows",
            subtitle: "Full episodes",
            icon: "clock.arrow.circlepath",
            destination: AnyView(PastShowsView()),
            image: "laura"
        ),
        HomeCard(
            title: "Segments",
            subtitle: "Best moments",
            icon: "rectangle.stack",
            destination: AnyView(SegmentsView()),
            image: "rosenberg"
        ),
        HomeCard(
            title: "Events",
            subtitle: "Tickets & meetups",
            icon: "ticket",
            destination: AnyView(EventsView()),
            image: "elr"
        ),
        HomeCard(
            title: "Merchandise",
            subtitle: "Shop the drop",
            icon: "bag",
            destination: AnyView(MerchView()),
            image: "elr"
        )
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack{
                Text("ELR")
                    .foregroundColor(.elrGold)
                    .fontWeight(.bold)
                Spacer()
                Text(Date.now.formatted(date: .long, time: .omitted))
                    .foregroundColor(.elrBlue)
                    .fontWeight(.bold)
            }
            .font(.title2)
            .fontWeight(.bold)
            
            LazyVGrid(columns: [
                GridItem(.flexible(), spacing: 12),
                GridItem(.flexible(), spacing: 12)
            ], spacing: 12) {
                ForEach(cards) { card in
                    NavigationLink {
                        card.destination
                    } label: {
                        HomeCardView(card: card)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 0)
        }
        .padding(.top, 4)
    }
}

struct HomeCard: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let icon: String
    let destination: AnyView
    let image: String?
}

struct HomeCardView: View {
    let card: HomeCard
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: card.icon)
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundColor(.white)
                    .shadow(color: Color.black.opacity(0.8), radius: 1, x: 0, y: 1)
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(Color.white.opacity(0.75))
                    .shadow(color: Color.black.opacity(0.8), radius: 1, x: 0, y: 1)
            }
            Text(card.title)
                .font(.headline)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .shadow(color: Color.black.opacity(0.8), radius: 1, x: 0, y: 1)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            
            Text(card.subtitle)
                .font(.subheadline)
                .foregroundColor(.white)
                .shadow(color: Color.black.opacity(0.8), radius: 1, x: 0, y: 1)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            
            Spacer(minLength: 0)
        }
        .padding(14)
        .frame(height: 130)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.elrBackground)
        .background(
            Image(card.image ?? "elr")
                .resizable()
                .scaledToFill()
                .clipped()
                .blur(radius: 2)
                .opacity(0.3)
        )
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(Color.elrBlue.opacity(0.6), lineWidth: 2)
                .blur(radius: 3)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(Color.elrBlue, lineWidth: 1)
        )
        .shadow(color: Color.elrBlue.opacity(0.15), radius: 12, x: 0, y: 6)
    }
}

// MARK: - Live Stream View

struct LiveStreamView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    // Video player at the top
                    VideoPlayerView(
                        videoURL: nil, // Replace with actual live stream URL
                        title: "Live Morning Show",
                        isLive: true
                    )
                    
                    // Tabs section underneath
                    TabbedContentView()
                }
                .frame(maxWidth: .infinity)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    HStack(spacing: 8) {
                        Circle()
                            .fill(Color.red)
                            .frame(width: 8, height: 8)
                        Text("LIVE")
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                    }
                }
            }
        }
    }
}

// MARK: - Destination Views

struct LiveView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Video player at the top
                VideoPlayerView(
                    videoURL: nil, // Replace with actual video URL
                    title: "Morning Show Episode",
                    isLive: false
                )
                
                // Tabs section underneath
                TabbedContentView()
            }
            .frame(maxWidth: .infinity)
        }
        .navigationTitle("Live")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct PastShowsView: View {
    @State private var episodes: [Episode] = sampleEpisodes
    
    var body: some View {
        ZStack {
            MusicBackground().ignoresSafeArea()
            
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(episodes) { episode in
                        NavigationLink {
                            EpisodeDetailView(episode: episode)
                        } label: {
                            EpisodeCard(episode: episode)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 20)
            }
        }
        .navigationTitle("Past Shows")
        .navigationBarTitleDisplayMode(.large)
    }
}

struct EpisodeCard: View {
    let episode: Episode
    
    var body: some View {
        HStack(spacing: 12) {
            // Thumbnail
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.elrBackground)
                    .frame(width: 120, height: 80)
                
                Image(systemName: "play.circle.fill")
                    .font(.system(size: 40))
                    .foregroundColor(.elrBlue)
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text(episode.title)
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
                
                Text(episode.date, style: .date)
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.7))
                    .lineLimit(1)
                
                HStack(spacing: 8) {
                    Label("\(episode.duration) min", systemImage: "clock")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.6))
                        .lineLimit(1)
                    
                    Label("\(episode.views) views", systemImage: "eye")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.6))
                        .lineLimit(1)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            Image(systemName: "chevron.right")
                .foregroundColor(.white.opacity(0.5))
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

struct EpisodeDetailView: View {
    let episode: Episode
    
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Video player at the top
                VideoPlayerView(
                    videoURL: episode.videoURL,
                    title: episode.title,
                    isLive: false
                )
                
                // Tabs section underneath
                TabbedContentView()
            }
            .frame(maxWidth: .infinity)
        }
        .navigationTitle(episode.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct Episode: Identifiable {
    let id = UUID()
    let title: String
    let date: Date
    let duration: Int
    let views: Int
    let videoURL: URL?
    
    init(title: String, date: Date, duration: Int, views: Int, videoURL: URL? = nil) {
        self.title = title
        self.date = date
        self.duration = duration
        self.views = views
        self.videoURL = videoURL
    }
}

let sampleEpisodes: [Episode] = [
    Episode(title: "Morning Show - December 30, 2024", date: Date().addingTimeInterval(-86400), duration: 45, views: 1250),
    Episode(title: "Morning Show - December 29, 2024", date: Date().addingTimeInterval(-172800), duration: 42, views: 980),
    Episode(title: "Morning Show - December 28, 2024", date: Date().addingTimeInterval(-259200), duration: 48, views: 1100),
    Episode(title: "Morning Show - December 27, 2024", date: Date().addingTimeInterval(-345600), duration: 40, views: 890),
]

struct SegmentsView: View {
    @State private var segments: [Segment] = sampleSegments
    
    var body: some View {
        ZStack {
            MusicBackground().ignoresSafeArea()
            
            NavigationStack {
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(segments) { segment in
                            SegmentCard(segment: segment)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 20)
                }
                .navigationTitle("Segments")
                .navigationBarTitleDisplayMode(.large)
            }
        }
    }
}

struct SegmentCard: View {
    let segment: Segment
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(segment.category.uppercased())
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.elrGold)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.elrGold.opacity(0.2))
                    .cornerRadius(8)
                
                Spacer()
                
                Text(segment.duration)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.6))
                    .lineLimit(1)
            }
            
            Text(segment.title)
                .font(.headline)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)
            
            Text(segment.description)
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.7))
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white.opacity(0.05))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.elrBlue.opacity(0.3), lineWidth: 1)
        )
    }
}

struct Segment: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let category: String
    let duration: String
}

let sampleSegments: [Segment] = [
    Segment(title: "Artist Interview", description: "Exclusive conversation with featured artist", category: "Interview", duration: "15 min"),
    Segment(title: "Music Review", description: "Breaking down the latest releases", category: "Review", duration: "10 min"),
    Segment(title: "Listener Call-In", description: "Taking calls from the community", category: "Interactive", duration: "20 min"),
    Segment(title: "Behind the Scenes", description: "What happens when the mics are off", category: "BTS", duration: "8 min"),
]

struct EventsView: View {
    var body: some View {
        ZStack {
            MusicBackground().ignoresSafeArea()
            
            NavigationStack {
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(sampleEvents) { event in
                            EventCard(event: event)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 20)
                }
                .navigationTitle("Events")
                .navigationBarTitleDisplayMode(.large)
            }
        }
    }
}

struct MerchView: View {
    var body: some View {
        PlaceholderScreen(title: "Merchandise", subtitle: "Shop merch (web view / Shopify later)")
    }
}

struct MoreView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    NavigationLink {
                        NewsFullView()
                    } label: {
                        MoreOptionCard(
                            title: "News",
                            icon: "newspaper.fill",
                            color: .elrBlue
                        )
                    }
                    .buttonStyle(.plain)
                    
                    NavigationLink {
                        PhotosView()
                    } label: {
                        MoreOptionCard(
                            title: "Photos",
                            icon: "photo.fill",
                            color: .elrGold
                        )
                    }
                    .buttonStyle(.plain)
                    
                    NavigationLink {
                        WallView()
                    } label: {
                        MoreOptionCard(
                            title: "Wall",
                            icon: "square.and.pencil",
                            color: .elrBlue
                        )
                    }
                    .buttonStyle(.plain)
                    
                    NavigationLink {
                        SettingsView()
                    } label: {
                        MoreOptionCard(
                            title: "Settings",
                            icon: "gearshape.fill",
                            color: .white.opacity(0.7)
                        )
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 20)
            }
            .navigationTitle("More")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct MoreOptionCard: View {
    let title: String
    let icon: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(color)
                .frame(width: 50, height: 50)
                .background(color.opacity(0.2))
                .cornerRadius(12)
            
            Text(title)
                .font(.headline)
                .fontWeight(.semibold)
                .foregroundColor(.white)
                .lineLimit(1)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.white.opacity(0.5))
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

struct SettingsView: View {
    var body: some View {
        ZStack {
            MusicBackground().ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    Text("Settings")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.top, 20)
                    
                    Text("App settings and preferences")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.7))
                }
            }
        }
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct PlaceholderScreen: View {
    let title: String
    let subtitle: String
    
    var body: some View {
        ZStack {
            MusicBackground().ignoresSafeArea()
            VStack(spacing: 10) {
                Text(title)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .shadow(color: Color.black.opacity(0.8), radius: 2, x: 0, y: 2)
                Text(subtitle)
                    .font(.body)
                    .foregroundColor(Color.white.opacity(0.75))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
            }
        }
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    Demo()
        .modelContainer(for: Item.self, inMemory: true)
}
