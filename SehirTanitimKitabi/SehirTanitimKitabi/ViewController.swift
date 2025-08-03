//
//  ViewController.swift
//  SehirTanitimKitabi
//
//  Created by Hatice Kar on 13.08.2024.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    var sehirDizisi = [Sehir]()
    var kullaniciSecimi : Sehir?
 
    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableView.delegate = self
        tableView.dataSource = self
        
        let istanbul = Sehir(isim: "İstanbul", bolge: "MARMARA", gorsel: UIImage(named: "istanbul")!)
        let ankara = Sehir(isim: "Ankara", bolge: "İÇ ANADOLU", gorsel: UIImage(named: "ankara")!)
        let izmir = Sehir(isim: "İzmir", bolge: "EGE", gorsel: UIImage(named: "izmir")!)
        let antalya = Sehir(isim: "Antalya", bolge: "AKDENİZ", gorsel: UIImage(named: "antalya")!)
        let mardin = Sehir(isim: "Mardin", bolge: "GÜNEYDOĞU ANADOLU", gorsel: UIImage(named: "mardin")!)
        let diyarbakir = Sehir(isim: "Diyarbakır", bolge: "GÜNEYDOĞU ANADOLU", gorsel: UIImage(named: "diyarbakir")!)
        
        sehirDizisi = [istanbul,ankara,izmir,antalya,mardin,diyarbakir]
   }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return sehirDizisi.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        cell.textLabel?.text = sehirDizisi[indexPath.row].isim // ismi göstermke için bu şekilde yazdık 
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        //SEÇİLİNCE NE OLACAĞINI BURAYA YAZIYORUZ
        
        kullaniciSecimi = sehirDizisi[indexPath.row]
        performSegue(withIdentifier: "toDetailsVC", sender: nil)
        // segue yapmadan önce hangi verinin aktarılacağını bulmamız ve bunu prepareforsegue ye aktarmamız gerek
        
        
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?){
        if segue.identifier == "toDetailsVC"{
            let destinationVC = segue.destination as! DetailsViewController
            destinationVC.secilenSehir = kullaniciSecimi
        }
    }


}

