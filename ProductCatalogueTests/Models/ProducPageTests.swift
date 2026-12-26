//
//  ProducPageTests.swift
//  ProductCatalogueTests
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation
@testable import ProductCatalogue
import XCTest

final class ProductPageTests: XCTestCase {
    func testProductPageCreation() {
        let product = Product(
            id: 1,
            title: "iPhone",
            price: 877777,
            rating: 5,
            thumbnail: nil,
            description: nil,
            image: [],
            reviews: []
        )
        let page = ProductPage(products: [product], total: 100, skip: 0, limit: 20)
        XCTAssertEqual(page.products.count, 1 )
        XCTAssertEqual(page.products.first?.id, 1)
        XCTAssertEqual(page.total, 100)
        XCTAssertEqual(page.limit, 20)
    }
}
