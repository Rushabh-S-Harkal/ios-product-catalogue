//
//  APIEndpoint.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation
enum APIEndpoint {
    
    case products(
        limit: Int,
        skip :Int,
        delay :Int?
    )
    
    case productDetail(
        id: Int,
        delay :Int?
    )
    
    private var baseUrl: String {
        "https://dummyjson` `com"
    }
    
    private var path: String {
        switch self {
        case .products:
            return "/products"
        case .productDetail(let id,_):
            return "/products/\(id)"
        }
    }
    
    private var queryItems: [URLQueryItem] {
        switch self {
        case .products(let limit, let skip, let delay):
            var items = [
                URLQueryItem(name: "limit", value: String(limit)),
                URLQueryItem(name: "skip", value: String(skip))
            ]
            
            if let delay {
                items.append(URLQueryItem(name: "delay", value: String(delay)))
            }
            
            return items
            
        case .productDetail(id: _, delay: let delay):
            
            guard let delay else{
                return []
            }
            
            return [
                URLQueryItem(name: "delay", value: String(delay))
            ]
        }
    }
    
    func makeRequest() throws -> URLRequest {
        
        guard var componants = URLComponents(string: baseUrl) else{
            throw NetworkError.invalidURL
        }
        
        componants.path = path
        
        componants.queryItems = queryItems.isEmpty ? nil : queryItems
        
        guard let url = componants.url else {
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url:url)
        
        request.httpMethod = "GET"
        
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        return request
    }
}
