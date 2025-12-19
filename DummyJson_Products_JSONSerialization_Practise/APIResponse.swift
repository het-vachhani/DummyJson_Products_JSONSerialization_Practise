//
//  Cart.swift
//  DummyJson_Products_JSONSerialization_Practise
//
//  Created by Mac on 10/10/25.
//

struct Products{
    var id : Int
    var title : String
    var price : Double
    var quantity : Int
    var total : Double
    var discountPercentage : Double
    var discountedTotal : Double
    var thumbnail : String
}

struct Cart{
    var id : Int
    var products : [Products]
    var total : Double
    var discountedTotal : Double
    var userId : Int
    var totalProducts : Int
    var totalQuantity : Int
}

struct APIResponse{
    var carts : [Cart]
    var total : Int
    var skip : Int
    var limit : Int
}
