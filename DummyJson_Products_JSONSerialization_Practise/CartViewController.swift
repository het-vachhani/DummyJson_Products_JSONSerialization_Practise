//
//  CartViewController.swift
//  DummyJson_Products_JSONSerialization_Practise
//
//  Created by Mac on 31/10/25.
//

import UIKit
import Kingfisher

class CartViewController: UIViewController {

    @IBOutlet weak var cartCollectionView: UICollectionView!
    @IBOutlet weak var cartItems: UILabel!
    @IBOutlet weak var cartQuantity: UILabel!
    @IBOutlet weak var cartPriceTotal: UILabel!
    @IBOutlet weak var cartPriceDiscounted: UILabel!
    
    var cartContainer : Cart?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        initiateCollectionView()
        registerCell()
        displayCartDetails()
    }
    
    func initiateCollectionView(){
        cartCollectionView.dataSource = self
        cartCollectionView.delegate = self
    }
    
    func registerCell(){
        let uiNib = UINib(nibName: "CartCollectionViewCell", bundle: nil)
        cartCollectionView.register(uiNib, forCellWithReuseIdentifier: "CartCollectionViewCell")
    }
    
    func displayCartDetails(){
        cartItems.text = "TotalProducts: \(cartContainer!.totalProducts)"
        cartQuantity.text = "TotalQuantity: \(cartContainer!.totalQuantity)"
        cartPriceTotal.text = "TotalPrice: \(cartContainer!.total)"
        cartPriceDiscounted.text = "DiscountedPrice: \(cartContainer!.discountedTotal)"
    }
}

extension CartViewController : UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {

        return (cartContainer?.products.count)!
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = cartCollectionView.dequeueReusableCell(withReuseIdentifier: "CartCollectionViewCell", for: indexPath) as! CartCollectionViewCell
        
        cell.cartIdLbl.text = "ProductId: \(cartContainer!.products[indexPath.item].id)"
        cell.cartTitleLbl.text = "Title: \(cartContainer!.products[indexPath.item].title)"
        cell.cartPriceLbl.text = "Price: \(cartContainer!.products[indexPath.item].price)"
        cell.cartQuantityLbl.text = "Qny: \(cartContainer!.products[indexPath.item].quantity)"
        cell.cartPriceTotal.text = "TotalPrice: \(cartContainer!.products[indexPath.item].total)"
        cell.cartDiscountPercentage.text = "Discount%: \(cartContainer!.products[indexPath.item].discountPercentage)"
        cell.cartDiscountedTotal.text = "Discounted Price: \(cartContainer!.products[indexPath.item].discountedTotal)"
        
        let image = cartContainer!.products[indexPath.item].thumbnail
        let imageUrl = URL(string: image)
        cell.cartImageView.kf.setImage(with: imageUrl)
        
        return cell
    }
}

extension CartViewController : UICollectionViewDelegate{
    
}

extension CartViewController : UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let spacing: CGFloat = 10
        let itemsPerRow: CGFloat = 1
        let totalSpacing = (itemsPerRow) * spacing
        let cellWidth = (collectionView.frame.width - totalSpacing) / itemsPerRow
        return CGSize(width: cellWidth, height: cellWidth * 1.2)
    }
}
