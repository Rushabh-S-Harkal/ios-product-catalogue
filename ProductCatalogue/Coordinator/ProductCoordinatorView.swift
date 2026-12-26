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
    private let factory: ProductFactory
    init(repository: any ProductRepository) {
        self.factory = ProductFactory(repository: repository)
    }
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            factory.makeProductListView { productID in
                coordinator.showProductDetail(
                    id: productID
                )
            }
            .navigationDestination(
                for: ProductRoute.self
            ) { route in
                switch route {
                case .productDetails(let productID):
                    factory.makeProductDetailView(
                        productID: productID
                    )
                }
            }
        }
    }
}
