//
//  ProductDetailViewModel.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 22/12/26.
//

import Foundation
import Combine


@MainActor

final class ProductDetailViewModel: ObservableObject {
    
    @Published private(set) var product: Product?
    
    @Published private(set) var state: ProductDetailState = .idle
    
    private let productID: Int
    private let respository: any ProductRepository
    
    init(productID: Int,
         repository: any ProductRepository
    ) {
        self.productID = productID
        self.respository = repository
    }
    
    func loadProducts() async {
        do{
            let result = try await respository.fetchProduct(id: productID)
            
            try Task.checkCancellation()
            
            product = result
            
            state = .loaded
            
        }
        catch is CancellationError{
            state = .idle
        }
        catch{
            state = .error("Unable to load product details, Please try again.")
        }
    }
    
    func retry() async {
        guard case .error = state else {
            return
        }
        
        state = .idle
        await loadProducts()
    }
}
