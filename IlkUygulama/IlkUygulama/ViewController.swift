//
//  ViewController.swift
//  IlkUygulama
//
//  Created by Hatice Kar on 9.08.2024.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var textLabel: UILabel!
    var firstText: String? //boş string
    
    override func viewDidLoad() {
        super.viewDidLoad()
        firstText = textLabel.text //istanbul ifadesini boş stringe atadım
        // artık firsttext = istanbul
    }
    
    @IBAction func buttonTiklandi(_ sender: Any) {
        if(textLabel.text == firstText){  //istanbul ifadesi istanbul ifadesine eşit mi diye baktım
            textLabel.text = "HATICE KAR" // eşit ise istnbul ifadesini hatice kar diye değiştirdim
        }
        else{ // eşit değilse yani farklı bir durum yazıyorsa textlabel i tekrar firsttext olan(istanbula) eşitledim
            textLabel.text = firstText
        }
    }
    
}

