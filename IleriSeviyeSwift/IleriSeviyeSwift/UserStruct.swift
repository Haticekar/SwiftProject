//
//  UserStruct.swift
//  IleriSeviyeSwift
//
//  Created by Hatice Kar on 18.10.2024.
//

import Foundation

struct UserStruct{
    var isim : String
    var yas : Int
    var meslek : String
    
    mutating func yasiBirArttir(){ // mutating değiştirilebilen fonksiyon 
        self.yas+=1
    }
}
