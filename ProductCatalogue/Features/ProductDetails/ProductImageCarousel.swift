//
//  ProductImageCarousel.swift
//  ProductCatalogue
//
//  Created by Anushree_Aarshabh on 22/12/26.
//

import Foundation
import SwiftUI

struct ProductImageCarousel: View {
    
    let images: [URL]
    
    var body: some View {
        if images.isEmpty {
            Image(systemName: "photo")
                .font(.largeTitle)
                .frame(height: 250)
        }
        else{
            TabView {
                ForEach(images,id: \.self) { imageURL in
                    AsyncImage(url : imageURL) { phase in
                        
                        switch phase {
                            
                        case .empty:
                            ProgressView()
                            
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFit()
                            
                        case .failure:
                            Image(systemName: "photo")
                                .foregroundColor(.gray)
                        @unknown default:
                            EmptyView()
                        }
                    }
                } .frame(maxWidth: .infinity)
            }
            .tabViewStyle(.page(indexDisplayMode: .always))
            .indexViewStyle(.page(backgroundDisplayMode: .always)) 
            .frame(height: 250)
        }
    }
}
