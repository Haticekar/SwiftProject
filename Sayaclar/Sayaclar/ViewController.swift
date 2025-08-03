//
//  ViewController.swift
//  Sayaclar
//
//  Created by Hatice Kar on 11.08.2024.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var label: UILabel!
    
    var timer = Timer()
    var kalanZaman = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        kalanZaman = 15
        label.text = "Zaman:  \(kalanZaman)"
    }

    @IBAction func baslatClick(_ sender: Any) {
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(timerFunction), userInfo: nil, repeats: true)
    }
    @objc func timerFunction(){
        label.text = "Zaman:  \(kalanZaman)"
        kalanZaman -= 1
        if kalanZaman <= 0 {
            label.text = "Zaman Bitti"
            timer.invalidate()
            kalanZaman = 15
        }
        
    }
}

