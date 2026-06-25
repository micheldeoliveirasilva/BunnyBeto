//
//  ContentView.swift
//  BunnyBeto
//
//  Created by Michel de Oliveira Silva on 08/04/26.
//

import SwiftUI
struct ContentView: View {
    
    @State var showNext: Bool = false
    
    var body: some View {
        
            ZStack {
                Image("forest1")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                    .opacity(0.9)
                  
                Image("BetoBunny")
                    .resizable()
                    .scaledToFit()
                    
                
                Button("Iniciar") {
                    print("iniciado")
                    showNext = true
                    
                }
                .frame(width: 200, height: 100)
                .buttonStyle(.glassProminent)
                .padding(.top, 200)
                .font(.system(size:15,
                              weight:.bold,
                              design:.serif))
                
            }
        

            .fullScreenCover(isPresented:$showNext){
                Page7()
            }
        }
}

#Preview {
    ContentView()
}
