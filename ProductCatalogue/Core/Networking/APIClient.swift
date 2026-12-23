//
//  APIClient.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation

protocol APIclient: Sendable {
    func request<T: Decodable & Sendable>(_ endpoint: APIEndpoint, as type: T.Type) async throws -> T
}
