//
//  CartCollectionViewCell.swift
//  DummyJson_Products_JSONSerialization_Practise
//
//  Created by Mac on 31/10/25.
//

import UIKit

class CartCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var cartIdLbl: UILabel!
    @IBOutlet weak var cartTitleLbl: UILabel!
    @IBOutlet weak var cartImageView: UIImageView!
    @IBOutlet weak var cartPriceLbl: UILabel!
    @IBOutlet weak var cartQuantityLbl: UILabel!
    @IBOutlet weak var cartPriceTotal: UILabel!
    @IBOutlet weak var cartDiscountPercentage: UILabel!
    @IBOutlet weak var cartDiscountedTotal: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

}
