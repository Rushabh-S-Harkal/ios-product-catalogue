//
//  ProductListViewModel.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation
import Combine

@MainActor
final class ProductListViewModel: ObservableObject {
    
    @Published private(set) var products: [Product] = []
    @Published private(set) var state:ProductListState = .idle
    
    private let repository: any ProductRepository
    
    init(repository: any ProductRepository){
        self.repository = repository
    }
    
    func loadProducts() async {
        
        guard state == .idle else{
            return
        }
        
        state = .loading
        
        do{
            let page = try await repository.fetchProducts(limit: 20, skip: 0)
            try  Task.checkCancellation()
            products = page.products
            state = products.isEmpty
            ? .empty
            : .loaded
        }
        catch is CancellationError{
            state = .idle
        }
        catch{
            state = .error("Unable to load products, please try again")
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
