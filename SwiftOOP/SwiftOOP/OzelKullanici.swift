//
//  OzelKullanici.swift
//  SwiftOOP
//
//  Created by Hatice Kar on 12.08.2024.
//

import Foundation
class OzelKullanici : Kullanici{ // kullanıcı sınıfından kalıtım aldım
    func yeniFonksiyon(){
        print("Yeni fonksiyon çalıştırıldı")
    }
    override func ornekFonksiyon() { //var olan fonksiyon üzerine yazmak için kullanılır
        super.ornekFonksiyon() // super in amacı kullanıcı sınıfı içerisinde olan fonksiyonu çalıştırmak için kullanılır 
        print("Ozelden çalışan ornek fonskiyon")
    }
    
}
