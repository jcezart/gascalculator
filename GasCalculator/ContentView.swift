//
//  ContentView.swift
//  GasCalculator
//
//  Created by Julio Cezar Teixeira on 24/07/26.
//

import SwiftUI

struct ContentView: View {
    
    @State var gasolina = ""
    @State var alcool = ""
    @State var resultado = ""
    
    func calcularPreco () {
        var precoGasolinaTexto = gasolina.replacingOccurrences(of: ",", with: ".")
        var precoAlcoolTexto = alcool.replacingOccurrences(of: ",", with: ".")
        
        var precoGasolina = Double(precoGasolinaTexto)
        var precoAlcool = Double(precoAlcoolTexto)
        
        if precoGasolina == nil || precoAlcool == nil {
            resultado = "Preencha o preço do Álcool e da Gasolina"
            return
        }
        
        if precoAlcool! / precoGasolina! <= 0.7 {
            resultado = "É melhor álcool"
        } else {
            resultado = "É melhor gasolina"
        }
        
    }
    
    var body: some View {
        VStack {
            
            Image(.logo)
                .resizable()
                .frame(width: 320, height: 100)
            
            Text("Saiba a melhor opçao para o abastecimento do seu carro")
                .font(.title3)
            
            TextField("Digite o preço da gasolina", text: $gasolina)
                .keyboardType(.decimalPad)
                .textFieldStyle(.roundedBorder)
            
            TextField("Digite o preço do álcool", text: $alcool)
                .keyboardType(.decimalPad)
                .textFieldStyle(.roundedBorder)
            
            Button("Calcular") {
                calcularPreco()
            }.buttonStyle(.borderedProminent)
            
            Text(resultado)
                .font(.headline)
                .foregroundColor(.blue)
            

        }
        .padding()
    }
}

#Preview {
    ContentView()
}
