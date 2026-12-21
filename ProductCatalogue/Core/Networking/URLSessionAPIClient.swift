//
//  URLSessionAPIClient.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation
final class URLSessionAPIClient: APIclient{
    
    
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func request<T: Decodable & Sendable>(_ endpoint: APIEndpoint, as type: T.Type) async throws -> T  {
        let request = try endpoint.makeRequest()
        
        let data:Data
        let response:URLResponse
        
        do{
            (data,response) = try await session.data(for: request)
        }
        catch{
            if error is CancellationError {
                throw CancellationError()
            }
            
            if let urlError = error as? URLError, urlError.code == .cancelled {
                throw CancellationError()
            }
            
            throw NetworkError.transportError
        }
        
        try Task.checkCancellation()
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard(200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.httpError(statusCode: httpResponse.statusCode)
        }
        
        let decoder = JSONDecoder()
        
        do{
            let decodedResponse = try decoder.decode(T.self, from: data)
            
            try Task.checkCancellation()
            
            return decodedResponse
        }
        catch is CancellationError{
            throw CancellationError()
        }
        catch{
            throw NetworkError.decodingFailed
        }
    }
}
