//
//  VideoPlayerView.swift
//  elr
//
//  Video player component for displaying podcast videos
//

import SwiftUI
import AVKit
import AVFoundation

struct VideoPlayerView: View {
    let videoURL: URL?
    let title: String
    let isLive: Bool
    
    @State private var player: AVPlayer?
    @State private var showControls = true
    
    init(videoURL: URL? = nil, title: String = "Morning Show", isLive: Bool = false) {
        self.videoURL = videoURL
        self.title = title
        self.isLive = isLive
    }
    
    var body: some View {
        VStack(spacing: 0) {
            if let url = videoURL, let player = player {
                VideoPlayer(player: player)
                    .frame(height: 220)
                    .frame(maxWidth: .infinity)
                    .clipped()
                    .onAppear {
                        player.play()
                    }
                    .onDisappear {
                        player.pause()
                    }
            } else {
                // Placeholder when no video URL is provided
                ZStack {
                    Color.elrBackground
                    
                    VStack(spacing: 12) {
                        Image(systemName: isLive ? "dot.radiowaves.left.and.right" : "play.rectangle.fill")
                            .font(.system(size: 48))
                            .foregroundColor(.elrBlue)
                        
                        Text(isLive ? "Live Stream" : "Video Player")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        Text(title)
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.7))
                            .lineLimit(2)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 16)
                    }
                }
                .frame(height: 220)
                .frame(maxWidth: .infinity)
            }
            
            // Video info bar
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .lineLimit(2)
                        .fixedSize(horizontal: false, vertical: true)
                    
                    if isLive {
                        HStack(spacing: 6) {
                            Circle()
                                .fill(Color.red)
                                .frame(width: 8, height: 8)
                            Text("LIVE")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(.red)
                        }
                    } else {
                        Text("Episode • 45 min")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.7))
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
                Button(action: {
                    // Share action
                }) {
                    Image(systemName: "square.and.arrow.up")
                        .foregroundColor(.elrBlue)
                        .font(.system(size: 18))
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color.elrBackground.opacity(0.8))
        }
        .frame(maxWidth: .infinity)
        .onAppear {
            if let url = videoURL {
                player = AVPlayer(url: url)
            }
        }
    }
}

#Preview {
    VideoPlayerView(title: "Morning Show Episode 123", isLive: false)
        .background(Color.black)
}

