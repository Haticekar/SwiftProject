//
//  ViewController.swift
//  ViewControllerProject
//
//  Created by Hatice Kar on 11.08.2024.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var birinciLabel: UILabel!
    @IBOutlet weak var textField: UITextField!
    var alinanSifre = ""
    
    override func viewDidLoad() { // en çok kullanılanlar
        super.viewDidLoad()
        print("View DidLoad") // Sadece view controller ilk oluştuğunda çağrılan bir şeydir
    }
    override func viewDidAppear(_ animated: Bool) {
        print("View DidAppear")
        
    }
    override func viewDidDisappear(_ animated: Bool) {
        print("View DidDisappear")
    }
    override func viewWillAppear(_ animated: Bool) { // en çok kullanılanlar 
        print("View WillAppear")
        textField.text = "" // yazdığımız şifre tekrar back e bastığımızda boş bir alan olsun diye text field ı boş tuttuk
        
    }
    override func viewWillDisappear(_ animated: Bool) {
        print("View WillDisappear")
    }
    
    @IBAction func kontrolEtTiklandi(_ sender: Any) {
        alinanSifre = textField.text!
        
        if alinanSifre == "Hatice Kar" {
            performSegue(withIdentifier: "toIkinciVC", sender: nil) // ID ile gitmesini sağladık
            print("Doğru şifre girdiniz.")
        }else {
            birinciLabel.text = "Şifreniz Yanlış"
            print("Yanlış şifre girdiniz")
        }
        
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) { // segue değişkendir
        if segue.identifier == "toIkinciVC" {
            //Ikinci vc bir değişken gibi tanımlanabilirse ikinci vc içindeki değişkenlere ulaşılabilir.
            let destinationVC = segue.destination as! IkinciViewController // CASTING işlemi -- force unwrapping
            //artık ikinci vc bir değişken olarak görülüyor
            destinationVC.verilenSifre = alinanSifre
        }
    }
    

}

