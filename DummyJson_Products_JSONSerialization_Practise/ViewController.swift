//
//  ViewController.swift
//  DummyJson_Products_JSONSerialization_Practise
//
//  Created by Mac on 10/10/25.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var productTableView: UITableView!
    
    var url : URL?
    var urlRequest : URLRequest?
    var urlSession : URLSession?
    
    var cartArray : [Cart] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        jsonSerialization()
        initiateTable()
        registerCell()
    }

    func initiateTable(){
        productTableView.dataSource = self
        productTableView.delegate = self
    }
    
    func registerCell(){
        let uiNib = UINib(nibName: "ProductTableViewCell", bundle: nil)
        productTableView.register(uiNib, forCellReuseIdentifier: "ProductTableViewCell")
    }
    
    func jsonSerialization(){
        url = URL(string: Constants.apiUrl)
        
        urlRequest = URLRequest(url: url!)
        urlRequest?.httpMethod = "GET"
        
        urlSession = URLSession(configuration: .default)
        let dataTask = urlSession?.dataTask(with: urlRequest!) { data, res, err in
            print(data!)
            print(res!)
            print(err as Any)
            
            let apiResponce = try! JSONSerialization.jsonObject(with: data!) as! [String : Any]
            let apiCart = apiResponce["carts"] as! [[String : Any]]
            for cartItem in apiCart{
                let cartId = cartItem["id"] as! Int
                
                var productArray : [Products] = []
                let cartProducts = cartItem["products"] as! [[String : Any]]
                for eachProduct in cartProducts{
                    let productId = eachProduct["id"] as! Int
                    let productTitle = eachProduct["title"] as! String
                    let productPrice = eachProduct["price"] as! Double
                    let productQuantity = eachProduct["quantity"] as! Int
                    let productTotal = eachProduct["total"] as! Double
                    let productDiscount = eachProduct["discountPercentage"] as! Double
                    let productDiscountedTotal = eachProduct["discountedTotal"] as! Double
                    let productThumbnail = eachProduct["thumbnail"] as! String
                    
                    let productObj = Products(id: productId,
                                              title: productTitle,
                                              price: productPrice,
                                              quantity: productQuantity,
                                              total: productTotal,
                                              discountPercentage: productDiscount,
                                              discountedTotal: productDiscountedTotal,
                                              thumbnail: productThumbnail)
                    
                    productArray.append(productObj)
                }
                
                let cartTotal = cartItem["total"] as! Double
                let cartDiscountedTotal = cartItem["discountedTotal"] as! Double
                let cartUserId = cartItem["userId"] as! Int
                let cartTotalProducts = cartItem["totalProducts"] as! Int
                let cartTotalQuantity = cartItem["totalQuantity"] as! Int
                
                let cartObj = Cart(id: cartId,
                                   products: productArray,
                                   total: cartTotal,
                                   discountedTotal: cartDiscountedTotal,
                                   userId: cartUserId, totalProducts: cartTotalProducts,
                                   totalQuantity: cartTotalQuantity)
                
                self.cartArray.append(cartObj)
            }
            print(self.cartArray)
            
            DispatchQueue.main.async {
                self.productTableView.reloadData()
            }
        }
        dataTask!.resume()
    }
}

extension ViewController : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.cartArray.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = productTableView.dequeueReusableCell(withIdentifier: "ProductTableViewCell", for: indexPath) as! ProductTableViewCell
        
        cell.productIdLbl.text = "id: \(self.cartArray[indexPath.row].id)"
        cell.productUserIdLbl.text = "userId: \(self.cartArray[indexPath.row].userId)"
        
        return cell
    }
}

extension ViewController : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60.0
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let sv = self.storyboard?.instantiateViewController(identifier: "CartViewController") as! CartViewController
        
        sv.cartContainer = cartArray[indexPath.row]
        
        self.navigationController?.pushViewController(sv, animated: true)
    }
}
