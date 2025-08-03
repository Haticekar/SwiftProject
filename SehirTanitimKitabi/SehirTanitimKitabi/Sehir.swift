//
//  Sehir.swift
//  SehirTanitimKitabi
//
//  Created by Hatice Kar on 13.08.2024.
//

import Foundation
import UIKit // UIKit kütüphanelerini burada kullanmak için böyle bir şey yaptık

class Sehir {
    
    var isim : String //var isim = ""
    var bolge : String
    var gorsel : UIImage //var gorsel = UIImage()
    
    init(isim:String, bolge:String, gorsel:UIImage){
        self.isim = isim
        self.bolge = bolge
        self.gorsel = gorsel 
    }
    
}
