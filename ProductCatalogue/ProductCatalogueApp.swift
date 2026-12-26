//
//  ProductCatalogueApp.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import SwiftUI

@main
struct ProductCatalogueApp: App {
    private let repository: any ProductRepository
    init() {
        let apiClient = URLSessionAPIClient()
        repository =
        RemoteProductRepository(
            apiClient: apiClient
        )
    }
    var body: some Scene {
        WindowGroup {
            ProductCoordinatorView(
                repository: repository
            )
        }
    }
}
