//
//  PaginationSate.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 22/12/26.
//

import Foundation

enum PaginationState: Equatable {
    case idle
    case loading
    case error(String)
    case finished
}
