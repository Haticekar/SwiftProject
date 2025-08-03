//
//  IkinciViewController.swift
//  ViewControllerProject
//
//  Created by Hatice Kar on 11.08.2024.
//

import UIKit

class IkinciViewController: UIViewController {
    
    @IBOutlet weak var ikinciLabel: UILabel!
    @IBOutlet weak var bulunanSifreLabel: UILabel!
    
    var verilenSifre = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        bulunanSifreLabel.text = verilenSifre // verilen şfirenin değeri bulunan şifre değerine atanacaktır
    }
}
