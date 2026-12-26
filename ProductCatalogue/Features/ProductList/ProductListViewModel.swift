//
//  ProductListViewModel.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Combine
import Foundation

@MainActor
final class ProductListViewModel: ObservableObject {
    @Published private(set) var products: [Product] = []
    @Published private(set) var state: ProductListState = .idle
    @Published private(set) var paginationState: PaginationState = .idle
    private let repository: any ProductRepository
    private let pageSize = 20
    private var nextSkip = 0
    private var totalProducts: Int?
    private var isRequestInProgress = false
    init(repository: any ProductRepository) {
        self.repository = repository
    }
    func loadProducts() async {
        guard state == .idle else {
            return
        }
        await loadPage(isInitial: true)
    }
    func loadMoreIfNeeded(currentProduct: Product) async {
        guard state == .loaded else {
            return
        }
        guard paginationState == .idle else {
            return
        }
        guard !isRequestInProgress else {
            return
        }
        guard shouldLoadMore(currentProduct: currentProduct) else {
            return
        }
        await loadPage(isInitial: false)
    }
    func retry() async {
        guard case .error = state else {
            return
        }
        await loadPage(isInitial: true)
    }
    func retryPagination() async {
        guard case .error = paginationState else {
            return
        }
        guard !isRequestInProgress else {
            return
        }
        await loadPage(isInitial: false)
    }
    private var hasMoreProducts: Bool {
        guard let totalProducts else {
            return true
        }
        return nextSkip < totalProducts
    }
    private func shouldLoadMore(currentProduct: Product) -> Bool {
        guard let index = products.firstIndex(where: { $0.id == currentProduct.id }
        ) else {
            return false
        }
        let threshold = max(products.count - 5, 0)
        return index >= threshold
    }
    private func loadPage(isInitial: Bool) async {
        guard !isRequestInProgress else {
            return
        }
        isRequestInProgress = true
        let requestedSkip = nextSkip
        updateLoadingState(isInitial: isInitial)
        defer {
            isRequestInProgress = false
        }
        do {
            let page = try await repository.fetchProducts(
                limit: pageSize,
                skip: requestedSkip
            )
            try Task.checkCancellation()
            updateProduct(with: page, isInitial: isInitial)
            updatePaginationState(with: page)
        } catch {
            handlePageError(error, isInitial: isInitial)
        }
    }
    private func updateLoadingState(isInitial: Bool) {
        if isInitial {
            state = .loading
        } else {
            paginationState = .loading
        }
    }
    private func updateProduct(
        with page: ProductPage,
        isInitial: Bool
    ) {
        if isInitial {
            products = page.products
        } else {
            let existingIds = Set(products.map(\.id))
            let newProducts = page.products.filter {
                !existingIds.contains($0.id)
            }
            products.append(contentsOf: newProducts)
        }
        totalProducts = page.total
        nextSkip = page.skip + page.products.count
    }
    func updatePaginationState(with page: ProductPage) {
        if products.isEmpty {
            state = .empty
            paginationState = .finished
            return
        }
        state = .loaded
        if page.products.isEmpty || !hasMoreProducts {
            paginationState = .finished
        } else {
            paginationState = .idle
        }
    }
    func handlePageError(_ error: Error, isInitial: Bool) {
        if Task.isCancelled ||
            error is CancellationError ||
            (error as? URLError)?.code == .cancelled {
            if isInitial {
                state = .idle
            } else {
                paginationState = .idle
            }
        } else {
            if isInitial {
                state = .error(error.localizedDescription)
            } else {
                paginationState = .error(error.localizedDescription)
            }
        }
    }
}
