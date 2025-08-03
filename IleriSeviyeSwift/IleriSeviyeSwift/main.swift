//
//  main.swift
//  IleriSeviyeSwift
//
//  Created by Hatice Kar on 18.10.2024.
//

import Foundation

//Struct --> Sınıf ile hemen hemen aynı -- Inheritance yok -- Stack(RAM) FILO -- daha hızlı ve daha basit -- value type, immutable -- initializer yapmıyoruz
//Class --> Inheritance var -- Heap(RAM) FIFO -- reference type, mutable -- objective-c var

let atilSinif = UserClass(isim: "Atıl", yas: 70, meslek: "Eğitmen")
//print(atilSinif.isim)

var atilStruct = UserStruct(isim: "Atıl", yas: 70, meslek: "Eğitmen")
//print(atilStruct.isim)

atilSinif.yas = 33
//print(atilSinif.yas)
atilStruct.yas = 33
//print(atilStruct.yas)

//Reference ve Value Farkı
let atilSinifKopyası = atilSinif
var atilStructKopyasi = atilStruct

//print(atilSinifKopyası.yas)//kopyalama her iki durumda da başarılı oldu
//print(atilStructKopyasi.yas)

atilStructKopyasi.yas = 34
atilSinifKopyası.yas = 34

//print(atilSinifKopyası.yas)
//print(atilStructKopyasi.yas)

//print(atilSinif.yas)
//print(atilStruct.yas)

//reference -- kopyalama yapıldığında tek bir obje var , 2 refereans var -- Class
// value -- kopyalama yapıldığında 2 obje var -- Struct 


//print(atilSinif.yas)
atilSinif.yasiBirArttir()
//print(atilSinif.yas)

print(atilStruct.yas)
atilStruct.yasiBirArttir()
print(atilStruct.yas)
print("")

//Tuple
var benimTuple = (10,20)
print(benimTuple.0)
var benimTuple2 = (10,20,30,40)
print(benimTuple2.3)
benimTuple2.3 = 50
print(benimTuple2.3)
let benimTuple3 = ("Hatice",33)
print(benimTuple3.1)
let benimTuple4 = ("Hatice",[1,2,3,4])
print(benimTuple4.1[2])

let benimNumaram : Int?
let benimString : (String,String)
benimString.0 = "Hatice"
benimString.1 = "Kar"
print(benimString.self)

let yeniTuple = (isim: "Hatice", soyisim: "Kar")
print(yeniTuple.isim)
print("")

//Guard Let

let numara = "Hatice"

func inteCevirenIfLet(string : String) ->Int {
    if let benimInt = Int(string){
        return benimInt
    }else {
        return 0
    }
}

print(inteCevirenIfLet(string: numara))

func inteCevirenGuardLet(string : String) ->Int {
    guard let benimInt = Int(string) else{
        return 0
    }
    return benimInt
    
}
print(inteCevirenGuardLet(string: numara))
/*
 The main difference between guard and if statements in swift are:

 The if statement is used to run code when a condition is met.
 The guard statement is used to run code when a condition is not met.
 */


//Switch - Case
let gunSayisi = 5
var gunStringi = ""
/*
if gunSayisi == 1 {
    gunStringi = "Pazartesi"
}else if gunSayisi == 2{
    gunStringi = "Salı"
}else if gunSayisi == 3 {
    gunStringi = "Çarşamba"
}else if gunSayisi == 4{
    gunStringi = "Perşembe"
}else{
    gunStringi = "Pazar"
}
*/

switch gunSayisi {
case 1 :
    gunStringi = "Pazartesi"
case 2:
    gunStringi = "Salı"
case 3 :
    gunStringi = "Çarşamba"
case 4:
    gunStringi = "Perşembe"
case 5:
    gunStringi = "Cuma"
case 6:
    gunStringi = "Cumartesi"
default:
    gunStringi = "Pazar"
}
print (gunStringi)


//Breakpoint
var sayi = 5

sayi+=1
print(sayi)
