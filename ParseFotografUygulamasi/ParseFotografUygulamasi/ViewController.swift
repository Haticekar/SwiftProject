//
//  ViewController.swift
//  ParseFotografUygulamasi
//
//  Created by Hatice Kar on 26.10.2024.
//

import UIKit
import Parse

class ViewController: UIViewController {
    
    @IBOutlet weak var kullaniciAdiText: UITextField!
    @IBOutlet weak var parolaText: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    @IBAction func girisYapTiklandi(_ sender: Any) {
        
        if kullaniciAdiText.text != "" && parolaText.text != "" {
            PFUser.logInWithUsername(inBackground: kullaniciAdiText.text!, password: parolaText.text!) { user, error in
                if error != nil {
                    self.hataMesaji(title: "Hata", message: error?.localizedDescription ?? "Hata")
                }else{
                    self.performSegue(withIdentifier: "toTabBar", sender: nil)
                }
            }
        }else{
            self.hataMesaji(title: "Hata", message: "Kullanıcı Adı ve Parola Giriniz!")
        }
    }
    
    @IBAction func kayitOlTiklandi(_ sender: Any) {
        
        if kullaniciAdiText.text != "" && parolaText.text != ""{
            let user = PFUser()
            user.username = kullaniciAdiText.text
            user.password = parolaText.text
            
            user.signUpInBackground { success, error in
                if error != nil {
                    self.hataMesaji(title: "Hata", message: error?.localizedDescription ?? "Hata")
                }else{
                    self.performSegue(withIdentifier: "toTabBar", sender: nil)
                }
            }
        }else{
            hataMesaji(title: "Hata", message: "Kullanıcı Adı ve Parola Girmelisiniz!")
        }
        
        
        
    }
    func hataMesaji(title: String, message: String){
        let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertController.Style.alert)
        let okButton = UIAlertAction(title: "OK", style: UIAlertAction.Style.default, handler: nil)
        alert.addAction(okButton)
        self.present(alert, animated: true)
    }
}



/*
 
 // SINIF OLUŞTURUP VERİ KAYDETMEK
 let parseObject = PFObject(className: "Meyve")
 parseObject["isim"] = "Armut"
 parseObject["kalori"] = 150
 parseObject.saveInBackground { success, error in
     if error != nil {
         print(error?.localizedDescription)
     }else{
         print("Upload bitti")
     }
 }
 
 // VERİ ÇEKME İŞLEMİ
 let query = PFQuery(className: "Meyve")
 //query.whereKey("isim", equalTo: "Elma")
 query.whereKey("kalori", greaterThan: 130)
 query.findObjectsInBackground { objects, error in
     if error != nil{
         print(error?.localizedDescription)
     }else{
         print(objects)
     }
 }

 */
