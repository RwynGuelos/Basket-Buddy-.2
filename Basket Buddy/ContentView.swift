//
//  ContentView.swift
//  Basket Buddy
//
//  Created by Guelos, Rwyn on 2026-04-27.
//

import SwiftUI

struct ContentView: View {

    @State private var plans: [Basket_Plan] = []

    @State private var showAddItem = false
    @State private var showSettings = false
    @State private var showLaunchScreen = true

    @State private var background: Color = .white
    @State private var selectedTheme = "Light"
    @State private var selectedDate = Date()

    @State private var budget: Double = 50

    // find plan for selected date
    var currentPlanIndex: Int? {
        plans.firstIndex {
            Calendar.current.isDate($0.date, inSameDayAs: selectedDate)
        }
    }

    var total: Double {
        guard let index = currentPlanIndex else { return 0 }
        return plans[index].items.reduce(0) { $0 + $1.price }
    }

    var body: some View {

        ZStack {

            if showLaunchScreen {

                VStack {
                    Image(.appLogo)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 350, height: 350)
                        .padding()
                    
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .black))
                    
                    Text ("Loading...")
                        .font(.title3)
                        .foregroundStyle(.black)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(.main)
                .ignoresSafeArea()
                .onAppear {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                        withAnimation {
                            showLaunchScreen = false
                        }
                    }
                }

            } else {

                NavigationStack {

                    ZStack {
                        
                        background.ignoresSafeArea()

                        VStack(spacing: 12) {

                            // TITLE + DATE PICKER
                            DatePicker("Select Date", selection: $selectedDate, displayedComponents: .date)
                                .padding()

                            // ITEMS
                            if let index = currentPlanIndex {

                                List {
                                    Section(plans[index].title) {

                                        ForEach(plans[index].items) { item in
                                            HStack {
                                                Text(item.name)
                                                Spacer()
                                                Text("$\(item.price, specifier: "%.2f")")
                                                    .foregroundColor(.secondary)
                                            }
                                        }
                                        .onDelete { plans[index].items.remove(atOffsets: $0) }
                                    }
                                }
                                .scrollContentBackground(.hidden)

                            } else {
                                Spacer()
                                Text("No items for this date")
                                    .foregroundColor(.gray)
                                Spacer()
                            }

                            // TOTAL
                            Text("Total: $\(total, specifier: "%.2f")")
                                .font(.headline)
                                .padding(.bottom, 10)
                        }
                    }

                    .navigationTitle("Basket Buddy")

                    .toolbar {

                        ToolbarItem(placement: .topBarLeading) {
                            Button {
                                showSettings = true
                            } label: {
                                Image(systemName: "gearshape.fill")
                            }
                        }

                        ToolbarItem(placement: .topBarTrailing) {
                            Button {
                                showAddItem = true
                            } label: {
                                Image(systemName: "plus.circle.fill")
                            }
                        }
                    }

                    .sheet(isPresented: $showAddItem) {
                        Add_New_Item(plans: $plans, selectedDate: selectedDate)
                    }

                    .sheet(isPresented: $showSettings) {
                        Settings_View(
                            selectedTheme: $selectedTheme,
                            background: $background,
                        )
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
