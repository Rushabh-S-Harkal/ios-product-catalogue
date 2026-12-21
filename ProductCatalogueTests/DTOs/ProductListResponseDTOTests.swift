//
//  ProductListResponseDTOTests.swift
//  ProductCatalogueTests
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation
import XCTest
@testable import ProductCatalogue

final class ProductListResponseTests: XCTestCase{
    
    func testProductListResponseDecoding() throws{
        let json = """
{
"products": [
{
"id": 1,
"title": "product 1",
"price": 123445,
"rating":3,
"thumbnail":""
},
{
"id": 2,
"title": "product 2",
"price": 1445,
"rating":2,
"thumbnail":""
},
],
"total":100,
"skip":0,
"limit":20
}
"""
        let data = Data(json.utf8)
        
        let decoder = JSONDecoder()
        
        let response = try decoder.decode(ProductListResponseDTO.self, from: data)
        
        XCTAssertEqual(response.skip, 0)
        XCTAssertEqual(response.limit, 20)
        XCTAssertEqual(response.total, 100)
        XCTAssertEqual(response.products[0].title, "product 1")
        XCTAssertEqual(response.products[1].title, "product 2")
    }
}
