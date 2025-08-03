import UIKit


//FUNCTIONS -- Kod bloklarıdır  --- girdi alıp çıktı verebiliyorlar
// parametre alıp çıktı veren kod bloklarıdır. Ancak parametre almak zorunda değil çıktı vermek zorunda değil
func ornekFonksiyon(){
    print("Ornek")
}
ornekFonksiyon()

//Parametre -ınput
func myFunction(a:String){
    print(a)
}
myFunction(a: "Hatice")

func toplama(x:Int, y:Int){
    print(x+y)
}
toplama(x: 10, y: 20)
var numara = toplama(x: 20, y: 30)
print(numara) // bir şey döndürmediği için boş döndürüyor

func carpma(a:Int,b:Int) ->Int { //ben fonksiyonu yazdırıyorum ve bana Int döndürecek demek
    return a*b
}
var carpmaSonucu = carpma(a: 5, b: 8)
print(carpmaSonucu)

func logicFunction(x:Int,y:Int) ->Bool {
    if x>y {
        return true
    }else{
        return false
    }
}
logicFunction(x: 10, y: 20)

//OPSİYONELLER (Optionals)

var benimIsmim : String? //? demek benimIsmim in bir değeri olabilir ancak olmayadabilir -- string optional demek
benimIsmim?.uppercased()// böyle yapınca uygulama çalışacak çökmeyecek en azından nil gelecek
benimIsmim = "Hatice"
benimIsmim?.uppercased()

var kullaniciNumarası = "apple"
//Force Unwrapping
//var sonuc = Int(kullaniciNumarası)!*5 // ! demek ben yüzde yüz eminim ki bu değer int a dönüşücek  -- FATAL ERROR verir

var sonuc =  (Int(kullaniciNumarası) ?? 1) * 5 // kullanıcının değeri eğer ki int değerine çevrilemezse default değer olan 1 i alıp işlemi her halikurda yap diyoruz. Çevrilirse int değerine o zaman sen kullanıcı numarasını alç


if let yeniSonuc = Int(kullaniciNumarası){// eğer yapabilirsen eğer tanımlayabilrisen anlamına geliyor
    //en çok kullanılan opsiyonel 
    yeniSonuc*5
}else{
    print("Yanlış giriyorsun rakam giriniz..")
}
