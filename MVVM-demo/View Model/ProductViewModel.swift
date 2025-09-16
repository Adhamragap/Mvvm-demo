//
//  ProductViewModel.swift
//  MVVM-demo
//
//  Created by adham ragap on 16/09/2025.
//

import Foundation
class ProductViewModel {
    var sendPorductClosure:  ((productManager) -> Void)?
    func getDataFromModel(){
        ApiManager.getData(From:"https://dummyjson.com/products") { [weak self]( product:productManager?, error ) in
            guard let product = product else {
                return
            }
            self?.sendPorductClosure?(product)            
            if let error = error {
                print(error.localizedDescription)
            }
          
        }
    }
}
