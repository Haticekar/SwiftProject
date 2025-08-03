//
//  ViewController.swift
//  AlertController
//
//  Created by Hatice Kar on 11.08.2024.
//

import UIKit

class ViewController: UIViewController {
    
    
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var password2TextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func signUpClick(_ sender: Any) {
        
        if emailTextField.text == "" {
            // email girilmemiş uyarı mesajı
            alertOlustur(titleGirdisi: "Hata Mesajı", messageGirdisi: "Email yanlış veya eksik girdiniz.")
            
        } else if passwordTextField.text == "" {
            // şifre verilmemiş
            alertOlustur(titleGirdisi: "Hata Mesajı", messageGirdisi: "Şifreyi eksik veya yanlış girdiniz.")
            
        }else if passwordTextField.text != password2TextField.text {
            // parolalar uyuşmuyor
            alertOlustur(titleGirdisi: "Hata Mesajı", messageGirdisi: "Şifreler birbiriyle uyuşmuyor.")
            
        }else {
            // başarılı giriş
            alertOlustur(titleGirdisi: "Tebrikler", messageGirdisi: "Başarılı bir şekilde kayıt oluşturuldu.")
        }
        
    }
    func alertOlustur(titleGirdisi: String, messageGirdisi: String){
        let uyariMesaji = UIAlertController(title: titleGirdisi, message: messageGirdisi, preferredStyle: UIAlertController.Style.alert)
        
        let okButton = UIAlertAction(title: "OK", style: UIAlertAction.Style.default) { UIAlertAction in
            // OK Butonuna tıklanınca olacaklar bölümü buraya yazılır
            print("OK Butonuna tıklandı.")
        }
        uyariMesaji.addAction(okButton)
        self.present(uyariMesaji, animated: true , completion: nil) // self demek view controller da olan bir şeyi göstermek için yapılır
        // completion da işlem tamamlanınca bir şey yapayım mı demek
        
    }
    

}

