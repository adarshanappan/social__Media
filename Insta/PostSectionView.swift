//
//  PostSectionView.swift
//  Insta
//
//  Created by Adarsh on 11/09/25.
//

import SwiftUI

struct PostSectionView: View {
    let post:[PostModel] = [
        PostModel(id: 1, username: "Bob", userImage: "profile_3", postImages: ["profile_3", "profile_5", "profile_6"], likesCount: 56, likedBy: "steve_stephen", shareCount:70, caption: "My life My rules", comentCount: 8, postDate: "jan 12", subInfo: "My life My rules", isLiked: true, isAuth: false),
        PostModel(id: 2, username: "Rama", userImage: "profile_5", postImages: ["profile_5", "profile_3", "profile_6"], likesCount: 56, likedBy: "steve_stephen", shareCount:70, caption: "My life My rules", comentCount: 8, postDate: "jan 12", subInfo: "My life My rules", isLiked: true, isAuth: false),
        PostModel(id: 3, username: "Sanil", userImage: "profile_5", postImages: ["profile_5", "profile_3", "profile_6"], likesCount: 56, likedBy: "steve_stephen", shareCount:70, caption: "My life My rules", comentCount: 8, postDate: "jan 12", subInfo: "My life My rules", isLiked: true, isAuth: false),
    ]
    var body: some View {
//        ScrollView{
            VStack(alignment: .leading, spacing: 16){
                ForEach(post,id:\.id){ post in
                    PostCardView(post: post)
                }
            }
//        }
    }
}

#Preview {
    PostSectionView()
}
