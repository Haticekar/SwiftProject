//
//  UploadViewController.swift
//  PhotoSharingApp
//
//  Created by Hatice Kar on 14.10.2024.
//

import UIKit
import FirebaseCore
import FirebaseStorage
import FirebaseFirestoreInternal
import FirebaseAuth

class UploadViewController: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var yorumTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        imageView.isUserInteractionEnabled = true
        let gestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(gorselSec))
        imageView.addGestureRecognizer(gestureRecognizer)
    }
    @objc func gorselSec(){
        let pickerController = UIImagePickerController()
        pickerController.delegate = self
        pickerController.sourceType = .photoLibrary
        present(pickerController, animated: true)
    }
    
    @IBAction func uploadButtonTiklandi(_ sender: Any) {
        let storage = Storage.storage()
        let storageReference = storage.reference() // referasn bize bir konum belirtiyor
        let mediaFolder = storageReference.child("media")
        if let data = imageView.image?.jpegData(compressionQuality: 0.5){
            let uuid = UUID().uuidString
            let imageReference = mediaFolder.child("\(uuid).jpeg")
            //let imageReference = mediaFolder.child("image.jpeg") // burda farklı fotoğraflar yükleyince en sonuncuyu almıyor sadece son yükleneni alıyor
            imageReference.putData(data) { storagemetadata, error in
                if error != nil {
                    self.hataMesajiGoster(title: "Hata", message: error?.localizedDescription ?? "Hata Aldınız Tekrar Deneyiniz!")
                    
                }else{
                    imageReference.downloadURL { url, error in
                        if error == nil {
                            let imageUrl = url?.absoluteString // url nin string opsiyonel olmasını sağlıyor 
                            //print(imageUrl)
                            
                            if let imageUrl = imageUrl{ // opsiyonel olmaktan çıkarmaya çalışıyoruz
                                let firestoreDatabase = Firestore.firestore()
                                let firestorePost = ["gorselUrl" : imageUrl, "yorum" : self.yorumTextField.text!, "email" : Auth.auth().currentUser!.email, "tarih" : FieldValue.serverTimestamp()] as [String : Any]
                                
                                firestoreDatabase.collection("Post").addDocument(data: firestorePost) { error in
                                    if error != nil {
                                        self.hataMesajiGoster(title: "Hata", message: error?.localizedDescription ?? "Hata Aldınız, Tekrar Deneyiniz.")
                                    }else{ // else de ki amaç veri eklediğimiz de verinin eklenmesi ve feed a dönmemizi sağlıyor ve alanların boş olmasını sağlıyor
                                        self.imageView.image = UIImage(named: "gorsel")
                                        self.yorumTextField.text = ""
                                        self.tabBarController?.selectedIndex = 0 // dizi mantığı olarak feed a gelmek için 0. indexe yazdık
                                    }
                                } //post koleksiyonuna referans veriyoruz.
                            }
                        }
                    }
                }
            }
        }
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        //gorsel seçilince ne olacağına dair fonksiyon
        imageView.image = info[.originalImage] as? UIImage
        self.dismiss(animated: true, completion: nil)
    }
    
    func hataMesajiGoster(title : String, message : String){
        let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertController.Style.alert)
        let okButton = UIAlertAction(title: "OK", style: UIAlertAction.Style.default, handler: nil)
        alert.addAction(okButton)
        self.present(alert, animated: true)
    }
}
