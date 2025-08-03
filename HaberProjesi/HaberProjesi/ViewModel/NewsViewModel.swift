//
//  NewsViewModel.swift
//  HaberProjesi
//
//  Created by Hatice Kar on 23.10.2024.
//

import Foundation

// mvvm oluşturulan view kadar viewmodel olmasını bekler

//table view için strucut
struct NewsTableViewModel{
    let newsList : [News]
    
   /* func numberOfRowsInSection() -> Int {
        return self.newsList.count
    }
    
    func newsAtIndexPath(_ index: Int) -> NewsViewModel{
        let news = self.newsList[index]
        return NewsViewModel(news: news)
    }
    */
}
/*extension String {
    func test() {
        print("test")
    }
}
 
*/
extension NewsTableViewModel {
    func numberOfRowsInSection() -> Int {
        return self.newsList.count
    }
    
    func newsAtIndexPath(_ index: Int) -> NewsViewModel{
        let news = self.newsList[index]
        return NewsViewModel(news: news)
    }
}

//haberlerin kendisi için strucut
struct NewsViewModel{ // tekil işlemler için düşünülüyor
    let news : News // diziden tekile dönüştürmek gibi
    
    var title : String{
        return self.news.title
    }
    var story : String {
        return self.news.story
    }
}
