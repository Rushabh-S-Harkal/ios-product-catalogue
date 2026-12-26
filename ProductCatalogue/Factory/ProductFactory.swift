//
//  ProductFactory.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 26/12/26.
//

import Foundation
import SwiftUI
@MainActor
struct ProductFactory {
    private let repository: any ProductRepository
    init(repository: any ProductRepository) {
        self.repository = repository
    }
    func makeProductListView(
        onProductSelected: @escaping (Int) -> Void
    ) -> ProductListView {
        return ProductListView(
            viewModel: ProductListViewModel(
                repository: repository
            ),
            onProductSelected: onProductSelected)
    }
    func makeProductDetailView(
        productID: Int
    ) -> ProductDetailView {
            return ProductDetailView(
                viewModel: ProductDetailViewModel(
                    productID: productID,
                    repository: repository
            )
        )
    }
}
