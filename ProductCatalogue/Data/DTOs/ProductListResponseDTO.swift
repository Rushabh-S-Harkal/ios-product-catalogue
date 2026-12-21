//
//  ProductListResponseDTO.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation

struct ProductListResponseDTO: Decodable,Sendable {
    let products: [ProductDTO]
    let total: Int
    let skip: Int
    let limit: Int
}

