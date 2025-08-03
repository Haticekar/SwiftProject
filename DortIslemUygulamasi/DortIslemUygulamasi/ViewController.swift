//
//  ViewController.swift
//  DortIslemUygulamasi
//
//  Created by Hatice Kar on 10.08.2024.
//

import UIKit

class ViewController: UIViewController {
    var sonuc = 0

    @IBOutlet weak var ilkText: UITextField!
    @IBOutlet weak var ikinciText: UITextField!
    @IBOutlet weak var sonucLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func toplamaClick(_ sender: Any) {
        if let ilkSayi = Int(ilkText.text!){ // burada ilk ! boş string gelmesine karşı konuluyor 
            if let ikinciSayi = Int(ikinciText.text!){ //FORCE UNWRAP da denir
                sonuc = ilkSayi + ikinciSayi
                sonucLabel.text = String(sonuc)
            }
        }
    }
    
    @IBAction func cikarmaClick(_ sender: Any) {
        if let ilkSayi = Int(ilkText.text!){
            if let ikinciSayi = Int(ikinciText.text!){
                sonuc = ilkSayi - ikinciSayi
                sonucLabel.text = String(sonuc)
            }
        }
    }
    
    @IBAction func carpmaClick(_ sender: Any) {
        if let ilkSayi = Int(ilkText.text!){
            if let ikinciSayi = Int(ikinciText.text!){
                sonuc = ilkSayi * ikinciSayi
                sonucLabel.text = String(sonuc)
            }
        }
    }
    
    @IBAction func bolmeClick(_ sender: Any) {
        if let ilkSayi = Int(ilkText.text!){
            if let ikinciSayi = Int(ikinciText.text!){
                if ikinciSayi == 0 {
                    print("Sayı 0 a bölünemez.")
                }else{
                    sonuc = ilkSayi / ikinciSayi
                    sonucLabel.text = String(sonuc)
                }
                
            }
           
        }
        
        
    }
}

/*
 let ilkSayi = Int(ilkText.text!)!
 let ikinciSayi = Int(ikinciText.text!)!
 let sonuc = ilkSayi + ikinciSayi
 sonucLabel.text = String(sonuc)

 uygulamayı böylee yazarsak herhangi bir sstring ifade girersek text lere uygulama çöker FATAL ERROR alırız
 
 */
