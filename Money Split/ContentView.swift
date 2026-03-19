//
//  ContentView.swift
//  Money Split
//
//  Created by Kerim Ak on 18.03.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var moneySpent = 0.0
    @State private var numberOfPeople = 0
    @State private var tipPercentage = 20
    @FocusState private var amountIsFocused: Bool
    
    let tipPercentages = [0, 5, 10, 15, 20]
    
    var payPerPerson: Double {
        return (moneySpent + Double(tipPercentage)*moneySpent/100) / Double(numberOfPeople+2)
    }
    
    var body: some View {
        NavigationStack{
            Form{
                Section{
                    TextField("How much money: ", value: $moneySpent, format: .currency(code: Locale.current.currency?.identifier ?? "TRY"))
                        .keyboardType(.decimalPad)
                        .focused($amountIsFocused)
                    
                    Picker("Number of people: ", selection: $numberOfPeople){
                        ForEach(2..<100){
                            Text("\($0)")
                        }
                    }
                    .pickerStyle(.automatic)
                }
                
                Section("How much u wanna tip?"){
                    Picker("Percentage:", selection: $tipPercentage){
                        ForEach(tipPercentages, id: \.self){
                            Text($0, format: .percent)
                        }
                    }
                    .pickerStyle(.segmented)
                }
            
                
                Section{
                    Text(String(payPerPerson))
                    
                    
                }

            }
            .navigationTitle("Money Split")
            .navigationBarTitleDisplayMode(.automatic)
            .toolbar{
                if amountIsFocused {
                    Button("Done"){
                        amountIsFocused = falseÍ
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
