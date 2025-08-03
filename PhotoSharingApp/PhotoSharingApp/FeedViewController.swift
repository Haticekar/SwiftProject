//
//  FeedViewController.swift
//  PhotoSharingApp
//
//  Created by Hatice Kar on 14.10.2024.
//

import UIKit
import FirebaseFirestore
import SDWebImage // sd web image -- google search


class FeedViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet weak var tableView: UITableView!
    
    var postDizisi = [Post]()
    
    /*var emailDizisi = [String]()
    var yorumDizisi = [String]()
    var gorselDizisi = [String]()
   */
    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.delegate = self
        tableView.dataSource = self
        firebaseVerileriAl()
    }
    
    func firebaseVerileriAl(){
        
        
        let firestoreDatabase = Firestore.firestore()
        firestoreDatabase.collection("Post").order(by: "tarih", descending: true)  //whereField("email", isEqualTo: "hatice@gmail.com") filtreleme yapabiliriz
            .addSnapshotListener { snapshot, error in
            if error != nil {
                print(error?.localizedDescription ?? "Hata")
            }else{
                if snapshot?.isEmpty != true && snapshot != nil {
                    
                    //self.emailDizisi.removeAll(keepingCapacity: false)
                    //self.gorselDizisi.removeAll(keepingCapacity: false)
                    //self.yorumDizisi.removeAll(keepingCapacity: false)
                    
                    self.postDizisi.removeAll(keepingCapacity: false)
                    
                    for document in snapshot!.documents{
                        let documentId = document.documentID // id gerekirse
                        //print(documentId)
                        if let gorselUrl = document.get("gorselurl") as? String{
                            //self.gorselDizisi.append(gorselUrl)
                            if let yorum = document.get("yorum") as? String {
                                //self.yorumDizisi.append(yorum)
                                if let email = document.get("email") as? String {
                                    //self.emailDizisi.append(email)
                                    let post = Post(email: email, yorum: yorum, gorselUrl: gorselUrl)
                                    self.postDizisi.append(post)
                                }
                                
                            }
                        }
                    }
                    self.tableView.reloadData()
                }
            }
        }
    }
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        //return emailDizisi.count
        return postDizisi.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath) as! FeedCell  // tekrar kullanılabilen anlamında
        //cell.emailText.text = emailDizisi[indexPath.row]
        //cell.yorumText.text = yorumDizisi[indexPath.row]
        //cell.postImageView.sd_setImage(with: URL(string: self.gorselDizisi[indexPath.row]))
        
        cell.emailText.text = postDizisi[indexPath.row].email
        cell.yorumText.text = postDizisi[indexPath.row].yorum
        cell.postImageView.sd_setImage(with: URL(string: self.postDizisi[indexPath.row].gorselUrl))
        
        return cell
    }
    
}
