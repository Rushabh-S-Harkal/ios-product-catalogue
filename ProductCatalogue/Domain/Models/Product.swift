//
//  Product.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation

struct Product: Identifiable, Equatable, Sendable {
    let id: Int
    let title: String
    let price: Double
    let rating: Double
    let thumbnail: URL?
    let description: String?
    let image: [URL]
    let reviews: [Review]
}
