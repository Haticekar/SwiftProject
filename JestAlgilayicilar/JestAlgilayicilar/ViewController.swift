//
//  ViewController.swift
//  JestAlgilayicilar
//
//  Created by Hatice Kar on 11.08.2024.
//

import UIKit

class ViewController: UIViewController {
    
    var ankara = false
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var label: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        imageView.isUserInteractionEnabled = true
        let gestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(gorselDegistir))
        imageView.addGestureRecognizer(gestureRecognizer)
    }
    @objc func gorselDegistir(){
        if ankara == false {
            imageView.image = UIImage(named:"ankara")
            label.text = "ANKARA"
            ankara = true
            
        }else {
            imageView.image = UIImage(named:"istanbul")
            label.text = "ISTANBUL"
            ankara = false
            
        }
    }


}

