//
//  main.swift
//  SwiftOOP
//
//  Created by Hatice Kar on 12.08.2024.
//

import Foundation

//let kullanici = Kullanici() // obje= sınıf

/*let kullanici = Kullanici()
kullanici.isim = "Hatice"
kullanici.yas = 23
kullanici.meslek = "Ogrenci"
 */

let kullanici = Kullanici(isim: "Cihangir", yas: 10, meslek: "Öğrenci", tip: .AdminKullanici)

kullanici.yas = 9
print(kullanici.yas)
kullanici.ornekFonksiyon()
print(kullanici.isim)
print(kullanici.tip)

let kullanici2 = OzelKullanici(isim: "Hatice", yas: 23, meslek: "Universite", tip: .NormalKullanci)
print(kullanici2.meslek)
print("")
kullanici2.yeniFonksiyon()
kullanici2.ornekFonksiyon()

print(kullanici.sacRengiAl())
