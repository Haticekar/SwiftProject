//
//  Kullanici.swift
//  SwiftOOP
//
//  Created by Hatice Kar on 12.08.2024.
//

import Foundation

enum KullanciTipi { //sınıf dışında yazıldı
    case AdminKullanici
    case MisafirKullanici
    case NormalKullanci
    case YetkisizKullanci
    
}

class Kullanici {
    var isim : String = ""   //var isim = ""
    var yas : Int = 0      //var yas = 0
    var meslek : String = ""  //var meslek = ""
    var tip : KullanciTipi
    private var sacRengi : String = "Siyah"
    
    // isim yas ve meslek de default değerler atadık ancak init kullandığımız için atama yapmak zorunda da değildik Tip de atama yapmadan kullandık
    
    init(isim:String, yas:Int, meslek:String, tip:KullanciTipi){
        print("Init Çağrıldı.")
        
        self.isim = isim
        self.yas = yas
        self.meslek = meslek
        self.tip = tip
    }
    
    func ornekFonksiyon(){
        print("Ornek fonksiyon çağrıldı.")
    }
    private func testFonksiyonu(){
        print("test")
    }
    
    //ACCES LEVELS
    // open, public, internal, fileprivate, private
    // fonskiyonlarda bir şey yazmıyorsak internal
    // private sadece sınıf içinde ulaşılabilir demek
    
    func sacRengiAl() ->String{
        return self.sacRengi
    }
}
