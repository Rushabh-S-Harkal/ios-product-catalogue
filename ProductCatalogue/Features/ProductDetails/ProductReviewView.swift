//
//  ProductReviewView.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 22/12/26.
//

import Foundation
import SwiftUI

struct ProductReviewView: View {
    
    let review: Review
    var body: some View {
        
        VStack(alignment:.leading,spacing: 10) {
            HStack {
                Text(review.reviewerName)
                    .font(.headline)
                
                Spacer()
                
                HStack {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)

                    Text("\(review.rating)")
                        .font(.subheadline)
                }
            }
            
            Text(review.comments)
                .font(.body)
                .foregroundColor(.secondary)
                .fixedSize(
                horizontal: false, vertical: true
                )
            
            if let date = review.date {
                Text(date, style: .date)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(16)
        .frame(
            maxWidth: .infinity,
            alignment: .leading
        )
        .background(
            Color(.secondarySystemBackground)
        )
        .cornerRadius(12)
    }
    
}
