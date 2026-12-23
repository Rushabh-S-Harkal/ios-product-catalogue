//
//  ProductDTO.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation

struct ProductDTO: Decodable, Sendable {
    let id: Int
    let title: String
    let price: Double
    let rating: Double
    let thumbnail: String
    let description: String?
    let images: [String]?
    let reviews: [ReviewDTO]?
}
