//
//  productManager.swift
//  MVPdemo
//
//  Created by adham ragap on 15/09/2025.
//

import Foundation
struct productManager :Codable{
   var  products : [Product]
}
struct Product:Codable {
    var id:Int
    var title :String
    var category:String
    var price:Double
    var thumbnail:String
}

