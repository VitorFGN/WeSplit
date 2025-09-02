//
//  ContentView.swift
//  WeSplit
//
//  Created by Vitor Grangeia on 02/01/25.
//

import SwiftUI

struct ContentView: View {
    @State private var checkAmount = 0.0
    @State private var numberOfPeople = 0
    @State private var tipPercentage = 10
    @FocusState private var amountIsFocused: Bool
    
    let tipPercentages = [10, 15, 20, 25, 0]
    
    var totalPerPerson: Double {
        let peopleCount = Double(numberOfPeople + 2)
            let tipSelection = Double(tipPercentage)

            let tipValue = checkAmount / 100 * tipSelection
            let grandTotal = checkAmount + tipValue
            let amountPerPerson = grandTotal / peopleCount

            return amountPerPerson
    }
    
    var gorjeta: Double {
        let tipSelected = Double(tipPercentage)
        let tipValue = checkAmount / 100 * tipSelected
        return tipValue
    }

    var body: some View {
        NavigationStack {
            Form {
                    TextField("Amount", value: $checkAmount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                        .keyboardType(.decimalPad)
                        .focused($amountIsFocused)
                    
                    Picker("Numero de pessoas", selection: $numberOfPeople) {
                        ForEach(2..<100) { num_people in
                            Text("\(num_people) pessoas")
                        }
                    }.pickerStyle(.navigationLink)
                
                Section ("Quanto de gorjeta deseja incluir?") {
                    Picker("Porcentagem da gorjeta", selection: $tipPercentage) {
                        ForEach(0..<101) {
                            Text($0, format: .percent)
                        }
                    }.pickerStyle(.navigationLink)
                }
                
//                    Section ("Quanto de gorjeta deseja incluir?") {
//                        Picker("Porcentagem gorjeta", selection: $tipPercentage) {
//                            ForEach(tipPercentages, id: \.self) {
//                                Text($0, format: .percent)
//                            }
//                        }.pickerStyle(.segmented)
//                    }
                
                Section ("Valor da gorjeta") {
                    Text (gorjeta, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                        .foregroundStyle(tipPercentage == 0 ? .red : .black)
                }
                Section ("Quantidade por pessoa") {
                    Text(totalPerPerson, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                }
            }.navigationTitle("Divisão de contas")
                .toolbar {
                    if amountIsFocused {
                        Button("Concluído") {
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
