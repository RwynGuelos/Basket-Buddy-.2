//
//  Basket Plan.swift
//  Basket Buddy
//
//  Created by Guelos, Rwyn on 2026-04-28.
//

import Foundation

struct Basket_Plan: Identifiable {
    let id = UUID()

    var title: String
    var date: Date
    var items: [Basket_Buddy_Item]
}
