//
//  ProductMapper.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation

// MARK: - Review Mapping

extension ReviewDTO {
    func toDomain() -> Review {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [
            .withInternetDateTime,
            .withFractionalSeconds
        ]
        let reviewDate =  formatter.date(from: date)
        return Review(reviewerName: reviewerName, rating: rating, comments: comment, date: reviewDate)
    }
}

// MARK: - Product mapping

extension ProductDTO {
    func toDomain() -> Product {
        let imageURLs = (images ?? []).compactMap {
            URL(string: $0)
        }
        let productReview = (reviews ?? []).map {
            $0.toDomain()
        }
        return Product(
            id: id,
            title: title,
            price: price,
            rating: rating,
            thumbnail: URL(string: thumbnail),
            description: description,
            image: imageURLs,
            reviews: productReview)
    }
}

// MARK: - Product Page Mapping

extension ProductListResponseDTO {
    func toDomain() -> ProductPage {
        let domainProducts = products.map {
            $0.toDomain()
        }
        return ProductPage(products: domainProducts, total: total, skip: skip, limit: limit)
    }
}
