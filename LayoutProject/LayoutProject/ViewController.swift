//
//  ViewController.swift
//  LayoutProject
//
//  Created by Hatice Kar on 10.08.2024.
//

import UIKit

class ViewController: UIViewController {
    
    var benimDegiskenim = 4

    override func viewDidLoad() { // görünnüm ilk açıldığında bu gözükecek
        super.viewDidLoad()
        
        var benimDegiskenim = 5
        print(benimDegiskenim) // 5 e referans verecek
        print(self.benimDegiskenim) // sınıfın altındaki değere referans verecek

        let width = view.frame.size.width // güncel telefona göre boyut alıyor(view)
        let height = view.frame.size.height
        // aslında yukarıdaki ifadeler ekranların güncel boyutunu alıyor
        
        //LABEL
        let myLabel = UILabel() //BU bir görünümdür ve gösterdiği şey birkaç satırlık metindir
        // Burada UILabel() sınıfından yeni bir obje oluşturduk
        
        myLabel.text = "Test Label"
        
        myLabel.textAlignment = .center //NSTextAligment ın kısaltması ile . yazılmış
        
        myLabel.frame = CGRect(x: width*0.5-width*0.8/2, y: height*0.5-30, width: width*0.8, height: 60)
        
        view.addSubview(myLabel) // görünüme subview ekleyip kendi görünümümüzü oluşturduk
        
        //BUTTON
        let myButton = UIButton()
        myButton.setTitle("Test Button", for:UIControl.State.normal)// text değiştirme
        
        myButton.setTitleColor(UIColor.red, for:UIControl.State.normal)
        myButton.frame = CGRect(x: width*0.5-100, y: height*0.65, width: 200, height: 100)
        view.addSubview(myButton)
        
        myButton.addTarget(self, action: #selector(ViewController.benimFonskiyonum), for: UIControl.Event.touchUpInside)
        //action da butona tıklanınnca olaak olanlar gösteriliyor
        // fonksiyona ulaşmak view controllera ulaşmamız lazım 
        // self şu an da içinde bulunulan sınıfa referans veriyor
    }
    
    @objc func benimFonskiyonum(){  //=  IBAction func
        print("Kullanıcı butona tıkladı.")
    }


}

