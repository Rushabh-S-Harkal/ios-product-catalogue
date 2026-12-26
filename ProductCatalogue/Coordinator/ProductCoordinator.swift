//
//  AppCoordinator.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 23/12/26.
//

import Foundation
import SwiftUI

@MainActor
final class ProductCoordinator: ObservableObject {
    @Published var path: [ProductRoute] = []
    func showProductDetail(id: Int) {
        path.append(.productDetails(id: id))
    }
    func goBack() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    func popToRoot() {
        path.removeAll()
    }
}
