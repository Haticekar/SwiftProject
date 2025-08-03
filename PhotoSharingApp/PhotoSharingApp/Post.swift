//
//  Post.swift
//  PhotoSharingApp
//
//  Created by Hatice Kar on 15.10.2024.
//

import Foundation
class Post {
    var email : String
    var yorum : String
    var gorselUrl : String
    
    init(email: String, yorum: String, gorselUrl: String) {
        self.email = email
        self.yorum = yorum
        self.gorselUrl = gorselUrl
    }   
}

