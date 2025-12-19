//
//  ProductTableViewCell.swift
//  DummyJson_Products_JSONSerialization_Practise
//
//  Created by Mac on 31/10/25.
//

import UIKit

class ProductTableViewCell: UITableViewCell {

    @IBOutlet weak var productIdLbl: UILabel!
    @IBOutlet weak var productUserIdLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
