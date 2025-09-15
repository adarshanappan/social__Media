//
//  PostModel.swift
//  Insta
//
//  Created by Adarsh on 11/09/25.
//

import SwiftUI
struct PostModel: Identifiable {
    let id:Int
    let username:String
    let userImage:String
    let postImages:[String]
    let likesCount:Int
    let likedBy:String
    let shareCount:Int
    let caption:String
    let comentCount:Int
    let postDate:String
    let subInfo:String
    let isLiked:Bool
    let isAuth:Bool
}
