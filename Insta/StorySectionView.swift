//
//  StorySectionView.swift
//  Insta
//
//  Created by Adarsh on 10/09/25.
//

import SwiftUI

struct StorySectionView: View {
    let storys: [StoryModel] = [
        
        StoryModel(id: 1, username: "user1", image: "profile_3", isViewed: false, iscloseFirend: false, date: "10/09/25"),
        StoryModel(id: 2, username: "user2", image: "profile_5", isViewed: false, iscloseFirend: true, date: "10/09/25"),
        StoryModel(id: 3, username: "user3", image: "profile_6", isViewed: false, iscloseFirend: true, date: "10/09/25"),
        StoryModel(id: 1, username: "user1", image: "profile_3", isViewed: false, iscloseFirend: false, date: "10/09/25"),
        StoryModel(id: 2, username: "user2", image: "profile_5", isViewed: false, iscloseFirend: true, date: "10/09/25"),
        StoryModel(id: 3, username: "user3", image: "profile_6", isViewed: false, iscloseFirend: true, date: "10/09/25"),
        StoryModel(id: 1, username: "user1", image: "profile_3", isViewed: false, iscloseFirend: false, date: "10/09/25"),
        StoryModel(id: 2, username: "user2", image: "profile_5", isViewed: false, iscloseFirend: true, date: "10/09/25"),
        StoryModel(id: 3, username: "user3", image: "profile_6", isViewed: false, iscloseFirend: true, date: "10/09/25"),
    ]
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .center,spacing: 12) {
                ForEach(storys, id: \.id) { story in
                    StoryCardView(story: story)
                        .shadow(color: .gray.opacity(0.2), radius: 5, x: 5, y: 5)
                }
            }
            .padding(.top, 2)
            .padding(.leading, 2)
        }
    }
}

#Preview {
    StorySectionView()
}
