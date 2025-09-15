//
//  ContentView.swift
//  Insta
//
//  Created by Adarsh on 10/09/25.
//

import SwiftUI

struct ContentView: View {
    @State var selectedTab = 0
    var body: some View {
        TabView(selection: $selectedTab) {
           
            HomeView()
                .tabItem {
                    Image(systemName: selectedTab == 0 ? "house.fill" : "house")
                        .renderingMode(.template)
                }.tag(0)
            ExploreView()
                .tabItem{
                    Image(systemName: selectedTab == 1 ? "play.square.fill" : "play.square")
                        .renderingMode(.template)
                }
                .tag(1)
            NewPostView()
                .tabItem {
                    Image(systemName: selectedTab == 1 ? "plus.rectangle.fill" : "plus.rectangle")
                        .renderingMode(.template)
                }.tag(2)
            ReelView()
                .tabItem {
                    Image(systemName: selectedTab == 0 ? "movieclapper.fill" : "movieclapper")
                        .renderingMode(.template)
                }.tag(3)
            ProfileView()
                .tabItem {
                    Image(systemName: selectedTab == 0 ? "person.crop.circle.fill" : "person.crop.circle")
                }.tag(4)
        }
        .accentColor(.black)
    }
}

#Preview {
    ContentView()
}
