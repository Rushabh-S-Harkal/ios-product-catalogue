//
//  Review.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation

struct Review: Equatable, Sendable {
    let reviewerName: String
    let rating: Int
    let comments: String
    let date: Date?
}
