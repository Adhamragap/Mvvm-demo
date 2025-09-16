//
//  ViewController.swift
//  MVVM-demo
//
//  Created by adham ragap on 16/09/2025.
//

import UIKit
import SDWebImage

class ViewController: UIViewController {
    @IBOutlet weak var productTableView: UITableView!
    var productViewModel = ProductViewModel()
    var productsArray = [Product]()
    override func viewDidLoad() {
        super.viewDidLoad()
        productTableView.dataSource = self
        productViewModel.getDataFromModel()
        getProductFromApi()
    }

    private func getProductFromApi (){
        productViewModel.sendPorductClosure = { [weak self] product in
            self?.productsArray = product.products
            DispatchQueue.main.async {
                self?.productTableView.reloadData()
            }
        }
    }
}

extension ViewController:UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return productsArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "productCell", for: indexPath)
        let product = productsArray[indexPath.row]
        cell.textLabel?.text = product.title
        cell.detailTextLabel?.text  = "\(product.price)"
        cell.imageView?.sd_setImage(
                        with: URL(string: product.thumbnail),
                        placeholderImage: UIImage(named: "placeholder.png"))
        
        return cell
    }
    
    
}
