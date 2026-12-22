//
//  ProductDetailView.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 22/12/26.
//

import Foundation
import SwiftUI

struct ProductDetailView: View {
    @StateObject private var viewModel: ProductDetailViewModel
    
    init(productID: Int,
         repository: any ProductRepository
    ){
        _viewModel = StateObject(
            wrappedValue: ProductDetailViewModel (
                productID: productID,
        repository: repository
            )
        )
    }
    
    var body: some View{
        
        Group {
         
            switch viewModel.state {
                
            case .idle, .loading:
                
                ProgressView("Loading product details ...")
                
            case .loaded:
                
                if let product = viewModel.product {
                    productCreation(product)
                }
                else{
                    emptyView
                }
                
            case .empty:
                emptyView
                
            case .error(let message):
                errorView(message: message)
            }
            
        }
        .navigationTitle("Product Details")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.loadProducts()
        }
    }
    
    private func productCreation(_ product: Product) -> some View {
        ScrollView{
            VStack(alignment: .leading, spacing: 16) {
                AsyncImage(url: product.thumbnail) { phase in
                    
                    switch phase {
                        
                    case .empty:
                        ProgressView()
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFit()
                    case .failure:
                        Image(systemName: "photo")
                            .font(.largeTitle)
                            .foregroundColor(.gray)
                        
                    @unknown default:
                        EmptyView()
                        
                    }
                    
                }
                .frame(maxWidth: .infinity)
                .frame(height: 250)
                
                Text(product.title)
                Text(product.price,format: .currency(code: "USD"))
                Image(systemName: "star.fill")
                Text(product.rating,format: .number.precision(.fractionLength(1)))
                
                if let description = product.description {
                    Text(description)
                }
                
            }
        }
    }
    
    private var emptyView: some View {
        VStack {
            Image(systemName: "shippingbox")
            Text("product details unavailable")
        }
    }
    
    private func errorView(message:String) -> some View {
        
        VStack(spacing: 15) {
            
            Image(systemName: "exclaimationmark.triangle")
            Text(message)
            
            Button("Retry") {
                Task {
                    await viewModel.retry()
                }
            }
        }
    }
}
