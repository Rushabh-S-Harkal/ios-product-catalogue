//
//  ReviewModelTests.swift
//  ProductCatalogueTests
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation
import XCTest
@testable import ProductCatalogue

final class ReviewModelTests: XCTestCase {
    
    func testRevuewCreation() {
        let review = Review(reviewerName: "Rushabh", rating: 5, comments: "Very Good", date: nil)
        XCTAssertEqual(review.reviewerName, "Rushabh")
        XCTAssertEqual(review.rating, 5)
        XCTAssertEqual(review.comments, "Very Good")
        XCTAssertNil(review.date)
    }
}
