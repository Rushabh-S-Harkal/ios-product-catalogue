//
//  ProductDTOTests.swift
//  ProductCatalogueTests
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation
import XCTest

@testable import ProductCatalogue

final class ProductDTOTests:XCTestCase {
    
    func testProductDecoding() throws {
        
        let json = """
        {
            "id": 1,
            "title": "iPhone",
            "price": 130000,
            "rating": 4.5,
            "thumbnail": "https://dummyjson.com/image/i/products/1/thumbnail.jpg",
            "description": "Apple iPhone",
            "images": [],
            "reviews": [
        {
                "rating":4,
                "comment": "Excellent prduct",
                "date":"2025-04-30T09:41:02:053Z",
                "reviewerName":"John Doe",
                "reviewerEmail":"john@example.com"
        },
        {
                "rating":4,
                "comment": "Good prduct",
                "date":"2025-04-30T09:41:02:053Z",
                "reviewerName":"Rushabh Harkal",
                "reviewerEmail":"rushabh@example.com"
        }
        ]
        }
        """
        
        let data = Data(json.utf8)
        let decoder = JSONDecoder()
        let product = try decoder.decode(ProductDTO.self, from: data)
        
        XCTAssertEqual(product.id, 1)
        
        XCTAssertEqual(product.title, "iPhone")
        
        XCTAssertEqual(product.price, 130000)
        
        XCTAssertEqual(product.images?.count, 0)
        
        let reviews = try XCTUnwrap(product.reviews)
        
        XCTAssertEqual(reviews.count, 2)
        
        XCTAssertEqual(reviews[0].reviewerName, "John Doe")
        
        XCTAssertEqual(reviews[1].reviewerName, "Rushabh Harkal")
    }
}
