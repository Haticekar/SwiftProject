//
//  DetailsViewController.swift
//  AlisverisListesi
//
//  Created by Hatice Kar on 22.08.2024.
//

import UIKit
import CoreData

class DetailsViewController: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var isimTextField: UITextField!
    @IBOutlet weak var fiyatTextField: UITextField!
    @IBOutlet weak var bedenTextField: UITextField!
    @IBOutlet weak var kaydetButton: UIButton!
    
    var secilenUrunIsmi = ""
    var secilenUrunUUID: UUID?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if secilenUrunIsmi != ""{
            //Core data ki secilen ürün bilgilerini göster diyoruz
            
            //kaydetButton.isEnabled = false // BUTTON GÖZÜKÜR AMA TIKLANAMAZ
            kaydetButton.isHidden = true // buton hiç gözükmez
            
            if let uuidString =  secilenUrunUUID?.uuidString { // opsiyonel olmmaktan kurtarıyor
                let appDelegate = UIApplication.shared.delegate as! AppDelegate
                let context = appDelegate.persistentContainer.viewContext
                
                let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "Alisveris")
                fetchRequest.predicate = NSPredicate(format: "id = %@", uuidString) // filtre eklemek için yapılıyor
                //format bizden neyi filtrelemek istediğimizi soruyor diperi de neye göre filtreleyeceğimizi soruyor
                //%@ id uuidString e eşit olanları getir diyoruz.
                fetchRequest.returnsObjectsAsFaults = false
                
                do{
                    let sonuclar =  try context.fetch(fetchRequest)
                    if sonuclar.count > 0{
                        for sonuc in sonuclar as! [NSManagedObject]{
                            if let isim = sonuc.value(forKey: "isim") as? String{
                                isimTextField.text = isim
                            }
                            if let fiyat = sonuc.value(forKey: "fiyat") as? Int{
                                fiyatTextField.text = String(fiyat)
                            }
                            if let beden = sonuc.value(forKey: "beden") as? String{
                                bedenTextField.text = beden
                            }
                            if let gorselData = sonuc.value(forKey: "gorsel") as? Data{
                                let image = UIImage(data: gorselData)
                                imageView.image = image
                                
                            }
                        }
                    }
                } catch {
                    print("Hata var")
                }
            }
                
            
        }else{
            kaydetButton.isHidden  = false
            kaydetButton.isEnabled = false // gorsel seçilmeden butonun tıklanabilir olmadıpı
            isimTextField.text = ""
            fiyatTextField.text = ""
            bedenTextField.text = ""
        }

        let gestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(klavyeyiKapat)) // boş bir alana basınca kapatma işlemi 
        view.addGestureRecognizer(gestureRecognizer)
        
        imageView.isUserInteractionEnabled = true //kullanıcı etkileşimi
        let imgaeGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(gorselSec))
        imageView.addGestureRecognizer(imgaeGestureRecognizer)
    }
    
    @objc func gorselSec(){
        
        let picker = UIImagePickerController() //bazı sistem arayüzleri sayseinde bizim işimi kolaylaştırıyor
        picker.delegate = self
        picker.sourceType = .photoLibrary
        picker.allowsEditing = true
        present(picker, animated: true, completion: nil)
        
    }
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) { // görsel seçtiğimizde yaptığımız wşeyler
        //medya seçme bitince ne olacak onu gösteriyor.
        kaydetButton.isEnabled = true
        imageView.image = info[.editedImage] as? UIImage
        self.dismiss(animated: true, completion: nil) //bitirmek için
    }
    
    @objc func klavyeyiKapat(){
        view.endEditing(true)
    }
    
    @IBAction func kaydetTiklandi(_ sender: Any) {
        //savecotect den faydalanacağız.
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        let context = appDelegate.persistentContainer.viewContext
        
        let alisveris = NSEntityDescription.insertNewObject(forEntityName: "Alisveris", into: context)
        //core data içindeki entitylere buradan ulaşıyoruz. -- NSEntityDescription
        alisveris.setValue(isimTextField.text!, forKey: "isim")
        alisveris.setValue(bedenTextField.text!, forKey: "beden")
        if let fiyat = Int(fiyatTextField.text!){
            alisveris.setValue(fiyat, forKey: "fiyat")
        }
        //Universal Unique Id
        alisveris.setValue(UUID(), forKey: "id")
        let data = imageView.image!.jpegData(compressionQuality: 0.5)
        alisveris.setValue(data, forKey: "gorsel")
        
        do{
            try context.save()
            print("Kayıt edildi.")
        }catch{
            print("Hata var")
        }
        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "veriGirildi"), object: nil) //kayıt olmuş gözlemcilere bilgi yayarız
        self.navigationController?.popViewController(animated: true) //view controller a geri dönmek için
        
    }
    

}
