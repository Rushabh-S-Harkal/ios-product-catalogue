//
//  APIEndpointTests.swift
//  ProductCatalogueTests
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation
import XCTest
@testable import ProductCatalogue

final class APIEndpointTests: XCTestCase{
    
    func testProductListingEndpoint() throws {
        let endpoint = APIEndpoint.products(limit: 20, skip: 0, delay: nil)
        
        let request = try endpoint.makeRequest()
        
        XCTAssertEqual(request.url?.absoluteString, "https://dummyjson.com/products?limit=20&skip=0")
        
        XCTAssertEqual(request.httpMethod, "GET")
        
        XCTAssertEqual(request.value(forHTTPHeaderField: "ACCEPT"), "application/json")
    }
    
    func testProductDetailEndpoint() throws {
        let endpoint = APIEndpoint.productDetail(id: 5, delay: nil)
        
        let request = try endpoint.makeRequest()
        
        XCTAssertEqual(request.url?.absoluteString, "https://dummyjson.com/products/5")
    }
    
    func testProductListingWithDelay() throws {
        let endpoint =  APIEndpoint.products(limit: 20, skip: 0, delay: 2000)
        
        let request = try endpoint.makeRequest()
        
        XCTAssertEqual(request.url?.absoluteString, "https://dummyjson.com/products?limit=20&skip=0&delay=2000")
    }
    func testSecondPageEndpoint() throws {
        let endpoint =  APIEndpoint.products(limit: 20, skip: 20, delay: nil)
        
        let request = try endpoint.makeRequest()
        
        XCTAssertEqual(request.url?.absoluteString, "https://dummyjson.com/products?limit=20&skip=20")
    }
}


