//
//  AppRootView.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 23/12/26.
//

import Foundation
import SwiftUI

@MainActor
struct ProductCoordinatorView: View {
    @StateObject private var coordinator = ProductCoordinator()
    private let repository: any ProductRepository
    init(repository: any ProductRepository) {
        self.repository = repository
    }
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            ProductListView(repository: repository,
                            onProductSelected: { productID in
                coordinator.showProductDetail(id: productID)
            }
            )
            .navigationDestination(for: ProductRoute.self) { route in
                switch route {
                case .productDetails(let id):
                    ProductDetailView(productID: id, repository: repository)
                }
            }
        }
    }
}
