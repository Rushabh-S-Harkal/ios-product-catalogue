//
//  ProductRepository.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation

protocol ProductRepository: Sendable{
    func fetchProducts(limit: Int,skip:Int) async throws -> ProductPage
    
    func fetchProduct(id:Int) async throws -> Product
}
