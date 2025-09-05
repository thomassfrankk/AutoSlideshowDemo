//
//  CatDetailView.swift
//  AutoSlideshowDemo
//
//  Created by Thomas Frank on 4/9/25.
//

import SwiftUI

struct CatDetailView: View {
    let cat: Cat
    
    var body: some View {
        VStack(alignment: .leading) {
            Image(cat.imageName)
                .resizable()
                .scaledToFill()
                .frame(height: 600)
                .clipped()
            
            Text(cat.name)
                .font(.title)
                .fontWeight(.bold)
                .padding(.horizontal)
                .padding(.top)
            
            Text(cat.description)
                .font(.body)
                .foregroundColor(.secondary)
                .padding(.horizontal)
                .padding(.top, 2)
            
            Spacer()
        }
        .ignoresSafeArea(edges: .top)
    }
}

#Preview {
    NavigationStack {
        CatDetailView(
            cat: Cat(
                name: "Bengal Cat",
                imageName: "bengalCat",
                description: "Bengal cats are energetic, playful, and known for their striking spotted coats."
            )
        )
    }
}
