import UIKit

//LOOPS

//WHILE -- Bir şey olurken bir şey yapılırken

var x = 0
print("Döngü başladı")
while x<10 { //koşul doğru olduğu süreece çalıştır
    print(x)
    x+=1
}
print("Döngü bitti")

//FOR LOOP --Genelde diziler ile kullanılır

var myArray = ["Hatice","Şifanur","Cihangir","Cemile","Şamil"]
for name in myArray {
    print(name.uppercased())
}

var numaraDizisi = [10,20,30,40,50,60,70,80]

for numara in numaraDizisi {
    print(numara/5*3)
    
}

for yeniNumara in 1...10{ // 1 den 10 a kadar bir numara dizisi oluşturdu
    print(yeniNumara)
}

//IF KONTROLLERİ -- IF STATEMENTS
var benimYasim = 60
if benimYasim < 20 {
    print("Yaşın 20 den küçük ")
}else if benimYasim > 20 && benimYasim < 30 {
    print("20 li yaşlarındasın")
}else if benimYasim > 30 && benimYasim < 40 {
    print("30 lu yaşlarındasın")
}else{
    print("Yaşlısın")
}



