//
//  Add New Item.swift
//  Basket Buddy
//
//  Created by Guelos, Rwyn on 2026-04-28.
//

import SwiftUI

struct Add_New_Item: View {

    @Binding var plans: [Basket_Plan]
    var selectedDate: Date

    @Environment(\.dismiss) var dismiss

    @State private var itemName = ""
    @State private var itemPrice = ""

    var body: some View {

        NavigationStack {

            Form {

                Section("Add Item") {
                    TextField("Name", text: $itemName)
                    TextField("Price", text: $itemPrice)
                        .keyboardType(.decimalPad)
                }

                Section {
                    Button("Add Item") {

                        guard let price = Double(itemPrice),
                              !itemName.isEmpty else { return }

                        let newItem = Basket_Buddy_Item(name: itemName, price: price)

                        if let index = plans.firstIndex(where: {
                            Calendar.current.isDate($0.date, inSameDayAs: selectedDate)
                        }) {
                            plans[index].items.append(newItem)
                        } else {
                            plans.append(Basket_Plan(
                                title: "Grocery List",
                                date: selectedDate,
                                items: [newItem]
                            ))
                        }

                        dismiss()
                    }
                }
            }

            .navigationTitle("Add Item")

            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
}
