//
//  ViewController.swift
//  PhotoSharingApp
//
//  Created by Hatice Kar on 14.10.2024.
//

import UIKit
import FirebaseAuth


class ViewController: UIViewController {
    
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var sifreTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    @IBAction func girisYapTiklandi(_ sender: Any) {
        if emailTextField.text != "" && sifreTextField.text != "" {
            Auth.auth().signIn(withEmail: emailTextField.text!, password: sifreTextField.text!) { authdataresult, error in
                if error != nil {
                    self.hataMesaji(titleInput: "Hata", messageInput: error?.localizedDescription ?? "Hata Aldınız tekrar deneyiniz!")
                }else{
                    self.performSegue(withIdentifier: "toFeedVC", sender: nil)
                }
            }
          
        }
    }
    
    @IBAction func kaydetTiklandi(_ sender: Any) {
        if emailTextField.text != "" && sifreTextField.text != ""{
            //Kayıt olma işlemi
            Auth.auth().createUser(withEmail: emailTextField.text!, password: sifreTextField.text!) { authdataresult, error in
                if error != nil {
                    self.hataMesaji(titleInput: "Hata", messageInput: error?.localizedDescription ?? "Hata aldınız tekrar deneyiniz!") // firebase in default olarak vereceği hata
                    
                }else{ //hata yoksa
                    self.performSegue(withIdentifier: "toFeedVC", sender: nil)
                }
            } // firebaseAuth import edildi--- firebase in burda yaptığı işlemler asenkron çalışacak çünkü kullanıcı arayüzünü kitlemek istemiyoruz (ayrıca veritabanı ve depolama için de )
            
        }else{
            hataMesaji(titleInput: "Hata", messageInput: "Email ve parola giriniz!")
        }
    }
    
    func hataMesaji(titleInput : String, messageInput : String){
        let alert = UIAlertController(title: titleInput, message: messageInput, preferredStyle: UIAlertController.Style.alert)
        let okButton = UIAlertAction(title: "OKEY", style: UIAlertAction.Style.default, handler: nil)
        alert.addAction(okButton)
        self.present(alert, animated: true)
    }
    
}

