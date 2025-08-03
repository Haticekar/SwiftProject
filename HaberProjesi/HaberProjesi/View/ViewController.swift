//
//  ViewController.swift
//  HaberProjesi
//
//  Created by Hatice Kar on 23.10.2024.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    
    @IBOutlet weak var tableView: UITableView!
    private var newsTableViewModel : NewsTableViewModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.delegate = self
        tableView.dataSource = self
        
        // cellerin dinamik bir boyutta olması için
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = UITableView.automaticDimension
        
        veriAl()
        //let myString = "Hatice"
        //myString.test()
        
        
    }
    
    func veriAl(){
        let url = URL(string: "https://raw.githubusercontent.com/atilsamancioglu/BTK-iOSDataSet/master/dataset.json")
        
        WebService().downloadNews(url:url!) { (haberler) in
            if let haberler = haberler {
                //print(haberler)
                self.newsTableViewModel = NewsTableViewModel(newsList: haberler)
                
                DispatchQueue.main.async{
                  self.tableView.reloadData()
                }
            }
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        //return newsTableViewModel?.numberOfRowsInSection() // kaç tane veri olduğu gösterilir
        return newsTableViewModel == nil ? 0 : self.newsTableViewModel!.numberOfRowsInSection()
       
        
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell
    {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath) as! NewsCell
        let newsViewModel = self.newsTableViewModel?.newsAtIndexPath(indexPath.row) // bunu yapınca tekil bir model döndürecek
        cell.titleLabel.text = newsViewModel?.title
        cell.storyLabel.text = newsViewModel?.story
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

