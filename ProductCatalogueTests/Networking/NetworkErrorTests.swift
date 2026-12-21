//
//  NetworkErrorTests.swift
//  ProductCatalogueTests
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation
import XCTest
@testable import ProductCatalogue

final class NetworkErrorTests: XCTestCase {
    func testInvalidUrlErrorEquality() {
        let error1 = NetworkError.invalidURL
        let error2 = NetworkError.invalidURL
        
        XCTAssertEqual(error1, error2)
    }
    
    func testHttpErrorEquality() {
        let error1 = NetworkError.httpError(statusCode: 404)
        let error2 = NetworkError.httpError(statusCode: 404)
        
        XCTAssertEqual(error1, error2)
    }
}
