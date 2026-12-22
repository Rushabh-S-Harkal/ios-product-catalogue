//
//  RemoteProductRepositoryTests.swift
//  ProductCatalogueTests
//
//  Created by Anushree_Aarshabh on 22/12/26.
//

import Foundation
import XCTest

@testable import ProductCatalogue

final class RemoteProductRepositoryTests: XCTestCase {
    
    func testFetechProductSuccessfully() async throws {
        
        let json = """
{
  "products": [
    {
      "id": 1,
      "title": "iPhone",
      "price": 799,
      "rating": 4.4,
      "thumbnail": "https://example.com/iphone.jpg"
    }
  ],
  "total": 100,
  "skip": 0,
  "limit": 20
}
"""
        
        let mockApiClient = MockApiClient(responseData: Data(json.utf8))
        
        let repository = RemoteProductRepository(apiClient: mockApiClient)
        
        let page = try await repository.fetchProducts(limit: 20, skip: 0)
        
        
        XCTAssertEqual(page.products.count, 1)
        
        XCTAssertEqual(page.products.first?.id, 1)
        
        XCTAssertEqual(page.products.first?.title, "iPhone")
        
        XCTAssertEqual(page.total, 100)
        
        let requestedURLs = await mockApiClient.capturedURLs()
        
        XCTAssertEqual(requestedURLs.first?.absoluteString, "https://dummyjson.com/products?limit=20&skip=0&delay=2000")
    }

    func testFetchProductDetailScreen() async throws {
        let json = """
        {
    "id":5,
    "title": "Samsung Phone",
    "price":699,
    "rating":4,
    "thumbnail":"https://example.com/samsung.jpg"
        }
"""
        
        let mockApiClient = MockApiClient(responseData: Data(json.utf8))
        let repository = RemoteProductRepository(apiClient: mockApiClient)
        
        let product = try await repository.fetchProduct(id: 5)
        
        XCTAssertEqual(product.id, 5)
        let requestedURLs = await mockApiClient.capturedURLs()
        XCTAssertEqual(requestedURLs.first?.absoluteString, "https://dummyjson.com/products/5")
    }
    
    func testRepositoryPropogatesError() async throws {
        
        let mockAPIClient = MockApiClient(responseData: Data(),errorToThrow: .httpError(statusCode: 500))
        
        let repository = RemoteProductRepository(apiClient: mockAPIClient)
        
        do{
            _ = try await repository.fetchProducts(limit: 20, skip: 0)
            XCTFail("Expected repository to throw an error")
        }
        catch let error as NetworkError{
            XCTAssertEqual(error, .httpError(statusCode: 500))
            
        }
        catch{
            XCTFail("unexpected error: \(error)")
        }
    }
    
}
