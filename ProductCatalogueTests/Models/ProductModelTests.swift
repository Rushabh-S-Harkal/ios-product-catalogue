//
//  ProductModelTests.swift
//  ProductCatalogueTests
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation
@testable import ProductCatalogue
import XCTest

final class ProductModelTests: XCTestCase {
    func testProductCreation() {
        let product = Product(
            id: 1,
            title: "Iphone",
            price: 130000,
            rating: 4.5,
            thumbnail: URL(string: ""),
            description: "",
            image: [],
            reviews: [])
        XCTAssertEqual(product.id, 1)
        XCTAssertEqual(product.title, "Iphone")
        XCTAssertEqual(product.price, 130000)
        XCTAssertEqual(product.rating, 4.5)
        XCTAssertTrue(product.reviews.isEmpty)
    }
}
