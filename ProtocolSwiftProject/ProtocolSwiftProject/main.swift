//
//  main.swift
//  ProtocolSwiftProject
//
//  Created by Hatice Kar on 18.10.2024.
//

import Foundation

// protocol ler başka sınıflarda veya başka structlar da kullanalım diye var
/*
    Swift protocols act as blueprints for classes, structs, and enums, enabling them to adopt predefined properties and methods. Unlike interfaces in some other languages, Swift protocols can declare properties and permit a single type to conform to multiple protocols. This flexibility supports a range of use cases, including dependency injection and code testability.
 */
//A Swift Protocol is Swift's version of an Interface in object-oriented programming (OOP).
protocol Running {
    func myRun()
}

class Animal {
    func test(){
        print("test")
    }
}
class Dog : Running {
    func myRun() { // burda bu fonksiyonu koymak zorundayız çünkü inheritance aldık 
        print("Dog runs")
    }
    
    
}

let barley = Dog()
barley.myRun()

class Cat : Animal, Running {
    func myRun() {
        print("runs")
    }
    
    
}

let cat = Cat()
cat.test()
cat.myRun()

class Turtle : Animal {
 
 }
 let leonardo = Turtle()
leonardo.test()
 
struct Bird : Running {
    func myRun() {
        print("")
    }
    
    
}
let tweety = Bird()
tweety.myRun()
