//
//  ProductRowView.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 21/12/26.
//

import Foundation
import SwiftUI

struct ProductRowView: View{
    let product: Product
    
    var body: some View{
        HStack(spacing:12){
            AsyncImage(url: product.thumbnail) { phase in
                
                switch phase {
                    
                case .empty:
                    
                    ProgressView().frame(width: 80, height: 80)
                
                case .success(let image):
                    
                    image
                        .resizable()
                        .scaledToFit()
                        .frame(width:80,height: 80)
                
                case .failure:
                    
                    Image(systemName: "photo")
                        .resizable()
                        .scaledToFit()
                        .foregroundColor(.gray)
                        .frame(width:60,height: 60)
                    
                @unknown default:
                    
                    EmptyView()
                }
            }
            .frame(width:90,height: 90)
            
            
            VStack(alignment: .leading, spacing: 6) {

                Text(product.title)
                    .font(.headline)
                    .lineLimit(2)

                Text(product.price, format: .currency(code: "USD"))
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            Spacer(minLength: 8)
            
            HStack(spacing: 4) {
                Image(systemName: "star.fill")
                    .foregroundColor(.yellow)
                
                Text(product.rating,format: .number.precision(.fractionLength(1))).font(.caption)
                
            }
            .frame(width: 55, alignment: .trailing)
        }
        
        Spacer(minLength: 8)
    }
}
