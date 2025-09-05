//
//  Cat.swift
//  AutoSlideshowDemo
//
//  Created by Thomas Frank on 4/9/25.
//

import Foundation

struct Cat: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let imageName: String
    let description: String
}
