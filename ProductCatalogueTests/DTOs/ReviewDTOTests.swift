//
//  ReviewDTOTests.swift
//  ProductCatalogueTests
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation
import XCTest

@testable import ProductCatalogue

final class ReviewDTOTests: XCTestCase {
    func testReviewDecoding() throws {
        
        let json = """
{
"rating":4,
"date":"2025-04-30T09:41:02:053Z",
"reviewerName":"John Doe",
"reviewerEmail":"john@example.com",
"comment":"Very good"
}
"""
        let data = Data(json.utf8)
        
        let decoder = JSONDecoder()
        
        let review = try decoder.decode(ReviewDTO.self, from: data)
        
        XCTAssertEqual(review.comment, "Very good")
        XCTAssertEqual(review.date, "2025-04-30T09:41:02:053Z")
        XCTAssertEqual(review.reviewerName, "John Doe")
    }
}
