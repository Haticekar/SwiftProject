//
//  News.swift
//  HaberProjesi
//
//  Created by Hatice Kar on 23.10.2024.
//

import Foundation


struct News : Decodable {
    let title : String
    let story : String
}

// decodable = Kod Çözücü protokolü, verileri JSON veya XML gibi harici formatlardan yerel Swift türlerine çevirir
// encodable = Kodlanabilir, swift türlerini JSON veya XML gibi formatlara çevirir
// codable = decodable + encodable
