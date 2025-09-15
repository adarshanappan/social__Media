//
//  StoryCardView.swift
//  Insta
//
//  Created by Adarsh on 10/09/25.
//

import SwiftUI

struct StoryCardView: View {
    let story: StoryModel
    var body: some View {
        VStack (spacing: 10){
                    ZStack {
                        ringview()
                            .frame(width: 70, height: 70)
                        Image(story.image)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 64, height: 64)
                            .clipShape(Circle())
                    }
                    Text(story.username)
                        .fontWeight(.light)
                        .font(.system(size: 12))
                }
            }
            @ViewBuilder
            private func ringview() -> some View {
                if story.iscloseFirend {
                    Circle()
                        .stroke(Color.green, lineWidth: 3)
                } else if story.isViewed {
                    Circle()
                        .stroke(Color.gray.opacity(0.3), lineWidth: 3)
                } else {
                    Circle()
                        .stroke(
                            LinearGradient(colors: [Color.red, Color.orange, Color.purple],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 3
                        )
                }
                
            }
}

#Preview {
//    StoryCardView()
    StoryCardView(story: StoryModel(id: 1, username: "user1", image: "profile_6", isViewed: false, iscloseFirend: false, date: "october 1, 2025"))
}
