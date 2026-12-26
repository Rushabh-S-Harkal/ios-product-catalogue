//
//  ProductListView.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation
import SwiftUI
struct ProductListView: View {
    @StateObject private var viewmodel: ProductListViewModel
    let onProductSelected: (Int) -> Void
    init(
    viewModel: @autoclosure @escaping () -> ProductListViewModel, onProductSelected: @escaping (Int) -> Void
    ) {
        self.onProductSelected = onProductSelected
        _viewmodel = StateObject(
            wrappedValue: viewModel()
        )
    }
    var body: some View {
            Group {
                switch viewmodel.state {
                case .idle, .loading:
                    ProgressView("Loading products...")
                case .loaded:
                    productList
                case .empty:
                    emptyView
                case .error(let message):
                    errorView(message: message)
                }
            }
            .navigationTitle("Product Catalogue")
        .task {
            await viewmodel.loadProducts()
        }
    }
    private var productList: some View {

        List {

            ForEach(viewmodel.products) { product in

                Button {
                    onProductSelected(product.id)
                } label: {
                    ProductRowView(product: product)
                }
                .onAppear {
                    Task {
                        await viewmodel.loadMoreIfNeeded(
                            currentProduct: product
                        )
                    }
                }
            }

            switch viewmodel.paginationState {

            case .loading:

                HStack {
                    Spacer()

                    ProgressView("Loading more...")

                    Spacer()
                }

            case .error(let message):

                VStack(spacing: 8) {

                    Text(message)
                        .font(.caption)
                        .foregroundColor(.red)

                    Button("Retry") {
                        Task {
                            await viewmodel.retryPagination()
                        }
                    }
                    .buttonStyle(.bordered)
                }
                .frame(maxWidth: .infinity)

            case .idle, .finished:

                EmptyView()
            }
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
    private func errorView(message: String) -> some View {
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
