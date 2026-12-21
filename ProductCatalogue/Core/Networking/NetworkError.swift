//
//  NetworkError.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation

enum NetworkError: Error, Equatable {
case invalidURL
case invalidResponse
case httpError(statusCode: Int)
case decodingFailed
case transportError
}
