//
//  DetailsViewController.swift
//  SehirTanitimKitabi
//
//  Created by Hatice Kar on 13.08.2024.
//

import UIKit

class DetailsViewController: UIViewController {
    
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var sehirIsmiLabel: UILabel!
    @IBOutlet weak var sehirBolgeLabel: UILabel!
    
    var secilenSehir : Sehir? // opsiyonel olur geledebilir gelmeyedebilir
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        sehirIsmiLabel.text = secilenSehir?.isim
        sehirBolgeLabel.text = secilenSehir?.bolge
        imageView.image = secilenSehir?.gorsel
    }
    
}
