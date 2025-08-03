//
//  WebService.swift
//  HaberProjesi
//
//  Created by Hatice Kar on 23.10.2024.
//

import Foundation

// arka planda yapılan ve kullanıcın ana yüzünü kilitlemeden yapılan bir şey

class WebService {
    func downloadNews(url: URL, completion: @escaping([News]?) ->()){ // ne döndürmek istersek ne istiyorsak (News) yazacağız -- veri gelmezse ya da yoksa ? yazarız
        
        URLSession.shared.dataTask(with: url) { (data, response, error) in
            if let error = error {
                print(error.localizedDescription)
                completion(nil) //opsiyonel haberler dizisi bekliyor
            }else if let data = data {
                let haberlerDizisi = try? JSONDecoder().decode([News].self, from: data) //JSONU veriye çeviriyoruz - decode
                if let haberlerDizisi = haberlerDizisi {
                    completion(haberlerDizisi)
                }
            }
        }.resume() // taskı başlatmak için kullanıyoruz
    }
}

/*
 var completionHandlers: [() -> Void] = []
 func someFunctionWithEscapingClosure(completionHandler: @escaping () -> Void) {
     completionHandlers.append(completionHandler)
 }
 fonksiyon bittikten sonra ya da döndürmresi gereken şeyi döndürürse o zaman çalışır--> escaping
 */
