//
//  ApiManager.swift
//  MVPdemo
//
//  Created by adham ragap on 15/09/2025.
//

import Foundation
protocol NetworkProtocol {
   static func getData (From url:String,complation:@escaping(productManager?,Error?)->Void)
}
class ApiManager :NetworkProtocol{
    static func getData<T:Codable>(From url:String,complation:@escaping(T?,Error?)->Void){
         let url = URL(string: url)
            URLSession.shared.dataTask(with: url!) { data, response, error in
                guard let data = data else {
                    return
                }
               
                    do {
                        let product = try  JSONDecoder().decode(T.self, from: data)
                        complation(product,nil)
                    }catch (let error ){
                        complation(nil,error)
                    }
                if let error = error {
                    complation(nil,error)
                    print(error.localizedDescription )
                }
                    
                 
               
            }.resume()
    
    }
}
