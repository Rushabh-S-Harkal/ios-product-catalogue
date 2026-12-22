//
//  MockAPIClient.swift
//  ProductCatalogueTests
//
//  Created by Anushree_Aarshabh on 22/12/26.
//

import Foundation
@testable import ProductCatalogue

actor MockApiClient: APIclient {
    private let responseData: Data
    private let errorToThrow: NetworkError?
    
    private var requestedURLs: [URL] = []
    
    init(
        responseData: Data,
        errorToThrow: NetworkError? = nil
    ){
        self.responseData = responseData
        self.errorToThrow = errorToThrow
    }
    
    func request<T: Decodable & Sendable>(_ endpoint: APIEndpoint, as type: T.Type) async throws -> T {
        let request = try endpoint.makeRequest()
        
        if let url = request.url {
            requestedURLs.append(url)
        }
        
        if let errorToThrow{
            throw errorToThrow
        }
        
        return try JSONDecoder().decode(T.self, from: responseData)
    }
    
    
    func capturedURLs() -> [URL] {
        requestedURLs
    }
}
