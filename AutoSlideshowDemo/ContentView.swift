//
//  ContentView.swift
//  AutoSlideshowDemo
//
//  Created by Thomas Frank on 4/9/25.
//

import SwiftUI
import Combine

struct ContentView: View {
    let cats: [Cat] = [
        Cat(
            name: "Bengal Cat",
            imageName: "bengalCat",
            description: "Bengal cats are energetic, playful, and known for their striking spotted coats."
        ),
        Cat(
            name: "Norwegian Forest Cat",
            imageName: "norwegianForestCat",
            description: "Large, fluffy, and adventurous cats with thick coats made for cold climates."
        ),
        Cat(
            name: "Siamese Cat",
            imageName: "siameseCat",
            description: "Elegant and vocal cats with sleek bodies and striking blue eyes."
        ),
        Cat(
            name: "Persian Cat",
            imageName: "persianCat",
            description: "Gentle and calm cats with long, luxurious fur and sweet personalities."
        ),
        Cat(
            name: "Maine Coon Cat",
            imageName: "maineCoonCat",
            description: "Friendly giants of the cat world, with tufted ears and fluffy tails."
        )
    ]
    
    @State private var selection = 0
    @State private var timer = Timer.publish(every: 5, on: .main, in: .common).autoconnect()
    
    var body: some View {
        NavigationStack {
            VStack {
                TabView(selection: $selection) {
                    ForEach(cats.indices, id: \.self) { index in
                        NavigationLink {
                            CatDetailView(cat: cats[index])
                        } label: {
                            Image(cats[index].imageName)
                                .resizable()
                                .scaledToFill()
                                .frame(height: 500)
                                .clipped()
                                .overlay(alignment: .bottomLeading, content: {
                                    Text(cats[index].name)
                                        .font(.title2)
                                        .fontWeight(.bold)
                                        .foregroundColor(.white)
                                        .padding()
                                })
                        }
                        .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                .frame(height: 500)
                .onReceive(timer) { _ in
                    withAnimation {
                        selection = (selection + 1) % cats.count
                    }
                }
                
                Spacer()
            }
            .navigationTitle("Slideshow")
        }
    }
}

#Preview {
    ContentView()
}
