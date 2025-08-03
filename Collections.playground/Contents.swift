import UIKit

//COLLECTIONS
// ARRAY DİZİ LİSTE

var ilkDizimiz = ["Atıl","Zeynep","Atsal","Mehmet","Hülya"]
//Index
ilkDizimiz[0] //diziler 0. indexten başlar
ilkDizimiz[4].uppercased()
ilkDizimiz[2]="Osman"

var ikinciDizimiz = [10,20,30,40,50]
ikinciDizimiz[3]*5/10
ikinciDizimiz[2]*3


var karisikDizi = [100,200,"Hatice"] as [Any] // as-- Casting demek , any - Obje demek böyle kaydet diyebiliyoruz
var yeniDegisken = karisikDizi[2] as!String // ! demek ben bu ifadenin string olduğuna yüzde yüz eminim demek
yeniDegisken.uppercased()

karisikDizi.append("Zeynep")
karisikDizi.count
karisikDizi.last

var numaralarDizisi = [3,2,5,0,112,24,20]
numaralarDizisi.sort()
var harflerDizisi = ["a","k","b","f","z"]
harflerDizisi.sort()

// SET -- İçerisinde bir eleman sadece bir defa bulunur
//Bir elamanın birden fazla olmasını istemiyorsan SET kullan

var numaralar = [1,1,1,2,3,3,4,5,6]
var numaralarSet : Set = [1,1,1,2,3,3,4,5,6]
numaralarSet.remove(3)
print(numaralarSet)

var siparislerDizisi = ["Adana","Adana","İstanbul","İstanbul","İstanbul","Ankara","Ankara","Ankara","Ankara"]
siparislerDizisi.count
var siparislerSet = Set(siparislerDizisi)
siparislerSet.count

let birinciSet : Set = [40,50,60]
let ikinciSet : Set = [50,60,70]
let birlesimSeti = birinciSet.union(ikinciSet)

//DICTIONARY --> KEY-VALUE PAIRING ANAHTAR-KELİME EŞLEŞMESİ
let meyveDizi = ["Armut","Muz","Elma","Karpuz"]
var kalorilerDizisi = [100,150,200,120]

var meyveKaloriDictionay = ["Armut":100, "Muz":150, "Elma":120, "Karpuz":200]
meyveKaloriDictionay["Elma"]
meyveKaloriDictionay.keys
meyveKaloriDictionay.values

meyveKaloriDictionay["Muz"] = 250

