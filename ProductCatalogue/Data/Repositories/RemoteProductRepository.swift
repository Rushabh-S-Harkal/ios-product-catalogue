//
//  RemoteProductRepository.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation
final class RemoteProductRepository : ProductRepository{
    private let apiClient : any APIclient
    
    init(apiClient: any APIclient){
        self.apiClient = apiClient
    }
    
    func fetchProducts(limit: Int, skip: Int) async throws -> ProductPage {
        let response = try await apiClient.request(
            .products(
                limit: limit,
                skip: skip,
                delay: 2000
            ),
            as: ProductListResponseDTO.self
        )
        
        return response.toDomain()
    }
    
    func fetchProduct(id: Int) async throws -> Product {
        let response = try await
        apiClient.request(
            .productDetail(
                id: id,
                delay: nil
            ), as: ProductDTO.self
        )
        return response.toDomain()
    }
}
