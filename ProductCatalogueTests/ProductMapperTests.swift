//
//  ProductMapperTests.swift
//  ProductCatalogueTests
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation
import XCTest
@testable import ProductCatalogue

final class ProductMapperTests: XCTestCase {
    
    func testReviewMapping() throws {
        let json = """
{
"rating": 4,
"comment": "Good Product",
"date":"2025-04-30T09:41:02.53Z",
"reviewerName":"Rushabh",
"reviewerEmail":"rushabh@example.com"
}
"""
        
        let dto = try JSONDecoder().decode(ReviewDTO.self, from: Data(json.utf8))
        
        let review = dto.toDomain()
        
        XCTAssertEqual(review.reviewerName, "Rushabh")
        
    }
    
    //Mark: - Product Mapping
    
    func testProductMappingWithReviews() throws {
        
        let json = """
        {
        "id":1,
        "title":"iPhone",
        "price":6555876,
        "rating":5,
        "thumbnail":"https://example.com/iphone.jpg",
        "description":"smartphone",
        "images":[
        "https://example.com/iphone.jpg"
        ],
        "reviews":[
        {
        "rating":5,
        "comment":"Excellent",
        "date":"2025-04-30T09:41:02.053Z",
        "reviewerName":"Rushabh",
        "reviewerEmail":"rushabh@example.com"
        }
        ]
        }
        """
        
        let dto = try JSONDecoder().decode(ProductDTO.self, from: Data(json.utf8))
        
        let product = dto.toDomain()
        
        XCTAssertEqual(product.id, 1)
        
        XCTAssertEqual(product.title, "iPhone")
        
        XCTAssertEqual(product.reviews.first?.reviewerName, "Rushabh")
        
        XCTAssertEqual(product.thumbnail,URL(string: "https://example.com/iphone.jpg"))
    }
    
    //Mark: - Product Page Mapping
    
    func testProductPageMapping() throws {
        let json = """
{
"products": [
{
"id": 1,
"title": "product one",
"price": 100,
"rating": 4,
"thumbnail": "https://example.com/1.jpg"
}
],
"total":100,
"skip":0,
"limit":20
    }
"""
        
        let dto = try JSONDecoder().decode(ProductListResponseDTO.self, from: Data(json.utf8))
        let page = dto.toDomain()
        
        XCTAssertEqual(page.products.count, 1)
        
        XCTAssertEqual(page.products.first?.id, 1)
        
        XCTAssertEqual(page.total, 100)
    }
}
