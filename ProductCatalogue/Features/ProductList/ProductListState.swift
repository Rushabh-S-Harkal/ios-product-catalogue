//
//  ProductListState.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation
enum ProductListState: Equatable {
    case idle
    case loading
    case loaded
    case empty
    case error(String)
}
