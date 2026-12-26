//
//  ProductPage.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation

struct ProductPage: Equatable, Sendable {
    let products: [Product]
    let total: Int
    let skip: Int
    let limit: Int
}
