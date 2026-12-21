//
//  ProductListView.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation
import SwiftUI
struct productListView: View {
    @StateObject private var viewmodel : ProductListViewModel
    
    init(repository: any ProductRepository){
        _viewmodel = StateObject(wrappedValue: ProductListViewModel(repository: repository))
    }
    
    var body: some View {
        NavigationStack {
            Group {
                switch viewmodel.state {
                case .idle, .loading:
                    
                    ProgressView("Loading products...")
                    
                case .loaded:
                    
                    productList
                    
                case .empty:
                    
                    emptyView
                    
                case .error(let message):
                    
                  errorView(message:message)
                
                }
            }
            
            .navigationTitle("Product Catalogue")
        }
        .task {
            
            await viewmodel.loadProducts()
            
        }
    }
    
    
    private var productList: some View {
        
        List(viewmodel.products ) { product in
            
            ProductRowView(product: product)
            
        }
        .listStyle(.plain)
    }
    
    private var emptyView: some View {
        VStack(spacing: 12) {
            Image(systemName: "shippingbox")
                .font(.largeTitle)
                .foregroundColor(.gray)
            
            Text("No product available")
            
        }
    }
    
    private func errorView(message : String) -> some View{
        VStack(spacing: 16) {
            Image(systemName: "wifi.exclamationmark")
                .font(.largeTitle)
                .foregroundColor(.red)
            
            Text(message)
            
            Button("Retry") {
                Task {
                    await viewmodel.retry()
                }
            }
            .buttonStyle(.borderedProminent)
        }
    }
}
