//
//  ContentView.swift
//  Money Split
//
//  Created by Kerim Ak on 18.03.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var moneySpent: Double? = nil
    @State private var numberOfPeople = 0
    @State private var tipPercentage = 20
    @State private var selectedCurrency = Locale.current.currency?.identifier ?? "TRY"
    let currencies = ["TRY", "USD", "EUR", "GBP", "RUB"]
    @FocusState private var amountIsFocused: Bool
    
    let tipPercentages = [0, 5, 10, 15, 20]
    
    var payPerPerson: Double {
        let amount = moneySpent ?? 0
        return (amount + Double(tipPercentage)*amount/100) / Double(numberOfPeople+2)
    }
    
    var inputFormatter: NumberFormatter {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.currencyCode = selectedCurrency
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        return formatter
    }

    var currencyFormatter: NumberFormatter {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = selectedCurrency
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        return formatter
    }
    

    let currencySymbols: [String: String] = [
        "TRY": "₺",
        "USD": "$",
        "EUR": "€",
        "GBP": "£",
        "RUB": "₽"
    ]
    
    func currencySymbol(for code: String) -> String {
        return currencySymbols[code] ?? code
    }

    
    var body: some View {
        NavigationStack{
            Form{
                Section{
                    HStack {
                        Text("How much money:")
                        TextField("0.00", value: $moneySpent, formatter: inputFormatter)
                            .multilineTextAlignment(.trailing)
                            .keyboardType(.decimalPad)
                            .focused($amountIsFocused)
                        Picker("Currency:", selection: $selectedCurrency){
                            ForEach(currencies, id:\.self){ code in
                                Text(currencySymbol(for: code)).tag(code)
                            }
                        }
                        .labelsHidden()
 
                    }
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
                
                Section("Each person pays:"){
                    Text(NSNumber(value: payPerPerson), formatter: currencyFormatter)


                }

            }
            .navigationTitle("Money Split")
            .navigationBarTitleDisplayMode(.automatic)
            .toolbar{
                if amountIsFocused {
                    Button("Done"){
                        amountIsFocused = false
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
