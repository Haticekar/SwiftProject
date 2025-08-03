//
//  UploadViewController.swift
//  ParseFotografUygulamasi
//
//  Created by Hatice Kar on 26.10.2024.
//

import UIKit
import Parse

class UploadViewController: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var yorumTextField: UITextField!
    @IBOutlet weak var paylasButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let keyboardRecognizer = UITapGestureRecognizer(target: self, action: #selector(klavyeyiSakla))
        view.addGestureRecognizer(keyboardRecognizer)
        
        imageView.isUserInteractionEnabled = true
        let gestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(gorselSec))
        imageView.addGestureRecognizer(gestureRecognizer)
        
        paylasButton.isEnabled = false
    }
    
    @objc func gorselSec(){
        let pickerController = UIImagePickerController()
        pickerController.delegate = self
        pickerController.sourceType = .photoLibrary
        present(pickerController, animated: true)
    }
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        imageView.image=info[.originalImage] as? UIImage
        self.dismiss(animated: true, completion: nil)
        
        paylasButton.isEnabled = true
    }
    
    @objc func klavyeyiSakla(){
        view.endEditing(true)
    }
    
    @IBAction func paylasButtonClicked(_ sender: Any) {
        paylasButton.isEnabled = false
        
        let post = PFObject(className: "Post")
        let data = imageView.image?.jpegData(compressionQuality: 0.5)
        if let data = data{
            if PFUser.current() != nil{
                let parseImage = PFFileObject(name: "image.jpg", data: data)
                post["postGorsel"] = parseImage
                post["postYorum"] = yorumTextField.text
                post["postSahibi"] = PFUser.current()!.username!
                
                post.saveInBackground { success, error in
                    if error != nil {
                        let alert = UIAlertController(title: "Hata", message: error?.localizedDescription ?? "Hata", preferredStyle: UIAlertController.Style.alert)
                        let okButton = UIAlertAction(title: "OK", style: UIAlertAction.Style.default, handler: nil)
                        alert.addAction(okButton)
                        self.present(alert, animated: true)
                    }else{
                        self.yorumTextField.text = ""
                        self.imageView.image = UIImage(named: "gorsel")
                        self.tabBarController?.selectedIndex = 0 // feed vc ye gitmek için
                        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "yeniPost"), object: nil)
                    }
                }
            }
        }
        
    }
    
}
