//
//  ProductDetailState.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 22/12/26.
//

import Foundation
enum ProductDetailState: Equatable {
    case idle
    case loading
    case loaded
    case empty
    case error(String)
}
