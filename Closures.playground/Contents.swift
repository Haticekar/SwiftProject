import UIKit


func sum (num1: Int, num2: Int)->Int{
    return num1 + num2
}
sum(num1: 10, num2: 10)



func calculata(num1: Int, num2: Int, myFunction: (Int, Int)->Int) ->Int{ // burda myfunction çalıştırmak için değil referans vermek iiçin kullanılıyor
    return myFunction(num1, num2)
}
calculata(num1: 5, num2: 2, myFunction: sum)

calculata(num1: 4, num2: 9, myFunction: { (num1: Int, num2: Int) -> Int in
    return num1*num2
})

calculata(num1: 4, num2: 9, myFunction: { (num1,num2 ) -> Int in
    return num1*num2
})

calculata(num1: 40, num2: 9, myFunction: { (num1, num2)  in
    return num1*num2
})

calculata(num1: 40, num2: 9, myFunction: { (num1, num2)  in num1*num2
})

calculata(num1: 40, num2: 9, myFunction: {$0 * $1})

let myArray = [10,20,30,40,50]
func test(num1: Int)->Int{
    return num1/5
}
myArray.map(test)
myArray.map({$0/10})
