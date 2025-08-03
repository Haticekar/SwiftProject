//
//  ViewController.swift
//  UserDefaults
//
//  Created by Hatice Kar on 11.08.2024.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var notTextField: UITextField!
    @IBOutlet weak var zamanTextField: UITextField!
    @IBOutlet weak var notLabel: UILabel!
    @IBOutlet weak var zamanLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let kaydedilenNot = UserDefaults.standard.object(forKey: "not")  // anahtar kelimeleri burada kullanacağız.
        let kaydedilenZaman = UserDefaults.standard.object(forKey: "zaman")
        
        // as - casting demek  as?= string olarak cast etmeye çalış    as!= yüzde yüz string olarak bunları cast et diyor
        if let gelenNot = kaydedilenNot as? String {
            notLabel.text = "Yapılacak İş: \(gelenNot)"
        }
        
        if let gelenZaman = kaydedilenZaman as? String {
            zamanLabel.text = "Yapılacak İş: \(gelenZaman)"
        }
    }
    
   
    @IBAction func kaydetClick(_ sender: Any) {
        UserDefaults.standard.set(notTextField.text!, forKey: "not") // kaydedilen değer= notTextField.text  -- anahtar kelime - hangi anahtar ile kaydediyorsak aynı anahtar kelime ile geri alabiliyoruz -- sözlük gibi
        UserDefaults.standard.set(zamanTextField.text!, forKey: "zaman")
        
        notLabel.text = "Yapılacak İş: \(notTextField.text!)"
        zamanLabel.text = "Yapılacak Zaman: \(zamanTextField.text!)"
        
    }
    
    @IBAction func silClick(_ sender: Any) {
        let kaydedilenNot = UserDefaults.standard.object(forKey: "not")
        let kaydedilenZaman = UserDefaults.standard.object(forKey: "zaman")
        
        if(kaydedilenNot as? String) != "" {
            UserDefaults.standard.removeObject(forKey: "not")
            notLabel.text = "Yapılacak İş: "
            
        }
        if(kaydedilenZaman as? String) != "" {
            UserDefaults.standard.removeObject(forKey: "zaman")
            zamanLabel.text = "Yapılacak Zaman: "
        }
    }
    
}

