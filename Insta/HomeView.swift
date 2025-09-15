//
//  HomeView.swift
//  Insta
//
//  Created by Adarsh on 10/09/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationView {
            
            
            ScrollView {
                HStack {
                    Image("instagram_text_logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 140, height: 140)
                    
                    Image(systemName: "chevron.down")
                    
                        .foregroundColor(.black)
                        .fontWeight(.semibold)
                    Spacer()
                    ZStack {
                        Image(systemName: "heart")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 24, height: 24)
                        Text("")
                            .font(.caption)
                            .bold()
                            .foregroundColor(.white)
                            .padding(6)
                            .background(Color.red)
                            .clipShape(Circle())
                            .offset(x: 10, y: -10)
                        
                    }
                    ZStack {
                        Image("message_logo")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 24, height: 24)
                        Text("4")
                            .font(.caption)
                            .bold()
                            .foregroundColor(.white)
                            .padding(6)
                            .background(Color.red)
                            .clipShape(Circle())
                            .offset(x: 10, y: -10)
                    }
                    
                    
                }
                .frame(height: 50)
                .padding(.horizontal)
                
                StorySectionView()
                    .padding(.vertical, 16)
                    .padding(.leading, 10)
                
                PostSectionView()
                    .padding(.vertical, 16)
                    .padding(.horizontal, 10)
            }
        }
    }
}

#Preview {
    HomeView()
}
