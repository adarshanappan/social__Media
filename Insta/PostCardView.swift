//
//  PostCardView.swift
//  Insta
//
//  Created by Adarsh on 11/09/25.
//

import SwiftUI

struct PostCardView: View {
    let post:PostModel
   @State private var showTranslation:Bool = false
    @State private var currentIndex:Int = 0
    var body: some View {
        VStack(alignment:.leading,spacing: 5){
            HStack{
                Image(post.userImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 36, height: 36)
                    .clipShape(Circle())
                VStack(alignment:.leading,spacing: 2){
                    HStack{
                        Text(post.username)
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        if(post.isAuth){
                            Image(systemName: "checkmark.seal.fill")
                                .resizable()
//                                .font(.system(size: 10))
                                .frame(width: 16, height: 16)
                                .foregroundStyle(Color.blue)
                                
                        }
                    }
                    Text(post.subInfo)
                        .font(.caption)
                        .fontWeight(.regular)
                }
                Spacer()
                
                Button {
                    
                } label: {
                    Image(systemName: "ellipsis")
                        .foregroundStyle(Color.black)
                }

            }
            .padding(.horizontal,8)
            ZStack{
                TabView(selection: $currentIndex) {
                                    ForEach(post.postImages.indices, id: \.self) {
                                        i in
                                        Image(post.postImages[i])
                                            .resizable()
                                            .scaledToFit()
                                            .tag(i)
                                    }
                                }
                                .frame(height: 300)
                                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                if post.postImages.count > 1 {
                    Text("\(currentIndex+1)/\(post.postImages.count)")
                        .font(.caption)
                        .foregroundStyle(Color.white)
                        .padding(6)
                        .background(Color.black.opacity(0.7))
                        .cornerRadius(10)
                                              .padding(.trailing, 8)
                                              .padding(.top, 8)
                                              .frame(maxWidth: .infinity, alignment: .topTrailing)
                                              .offset(y: -120)
                }
            }
            if post.postImages.count > 1 {
                HStack(spacing: 6){
                    ForEach(0..<post.postImages.count, id: \.self) {
                        i in
                        Circle()
                            .fill(i == currentIndex ? Color.blue : Color.gray)
                            .frame(width: 8, height: 8)
                            .opacity(i == currentIndex ? 1 : 0.3)
                    }
                }
                .padding(.bottom,10)
                .frame(maxWidth: .infinity, alignment: .bottom)
            }
            HStack(spacing: 10) {
                            HStack(spacing: 4){
                                Button {
                                    //action like
                                } label: {
                                    Image(systemName: post.isLiked ? "suit.heart.fill" : "suit.heart")
                                        .font(.system(size: 24))
                                        .foregroundColor(post.isLiked ? .red : .black)
                                }
                                Text("\(post.likesCount)")
                                    .font(.title3)
                                    .fontWeight(.semibold)
                            }
                            
                            
                            //comment
                            HStack(alignment: .center, spacing: 6){
                                Button {
                                    //action of commenting
                                } label: {
                                    Image(systemName: "message")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 22, height: 22)
                                    
                                }
                                Text("\(post.comentCount)")
                                    .font(.title3)
                                    .fontWeight(.semibold)
                                    .offset(y: -1)
                            }
                            
                            //share/DM
                            HStack(spacing: 5) {
                                Button {
                                    //action
                                } label : {
                                    Image(systemName: "paperplane")
                                        .font(.system(size: 20))
                                        .font(.system(size: 20))
                                    
                                }
                                Text("\(post.shareCount)")
                                    .font(.title3)
                                    .fontWeight(.semibold)
                                    .offset(y: -1)
                            }
                            
                            Spacer()
                            
                            Button {
                                //save
                            }
                        label: {
                            Image(systemName: "bookmark")
                                .font(.system(size: 24))
                            
                        }
                            
                        }
                        //end hstack
                        .padding(.horizontal, 8)
                        .foregroundColor(Color(.darkGray))
            HStack{
               
                                Text("Liked by ")
                                    .fontWeight(.regular)
                                +
                                Text(post.likedBy)
                                    .fontWeight(.bold)
                                +
                                Text(" and ")
                                    .fontWeight(.regular)
                                +
                                Text("others")
                                    .fontWeight(.bold)
            }
            .padding(.horizontal, 8)
            .foregroundColor(Color(.darkGray))
            HStack(alignment: .firstTextBaseline, spacing: 5){
                            Text(post.username)
                                .fontWeight(.bold)
                                .fontWeight(.semibold)
                            +
                            Text(" ")
                            +
                            Text(showTranslation ? "Auto-translated text: Lorem ipsum dolor ..." : post.caption)
                                .fontWeight(.regular)
                        }
                        .padding(.horizontal, 8)
            HStack{
                            Text(post.postDate)
                                .font(.caption)
                                .foregroundColor(.gray)
                            
                            Button {
                                showTranslation.toggle()
                            } label: {
                                Text(showTranslation ? "See original" : "See translation")
                                    .font(.caption)
                                    .foregroundColor(Color(.darkGray))
                                    .fontWeight(.bold)
                            }
                        }
                        .padding(.horizontal, 8)
                        .padding(.top, 2)
        }
     
    }
}

#Preview {
    PostCardView(post:PostModel (id: 1, username: "Bob", userImage: "profile_3", postImages: ["profile_3", "profile_5", "profile_6"], likesCount: 56, likedBy: "steve_stephen", shareCount:70, caption: "My life My rules", comentCount: 8, postDate: "jan 12", subInfo: "My life My rules", isLiked: false, isAuth: true))
}
