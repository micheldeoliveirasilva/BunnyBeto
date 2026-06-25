//
//  Page3.swift
//  BunnyBeto
//
//  Created by Michel de Oliveira Silva on 08/04/26.
//

import SwiftUI

struct Page3: View {
    
    @State var showNext: Bool = false
    
    var body: some View {
        ZStack {
            Image("forest2")
                .resizable()
                .scaledToFill()
            
            Button {
                print("clicado")
                var transition = Transaction()
                transition.disablesAnimations = true
                withTransaction(transition)
                {
                    showNext = true
                }
            }
            label: {
                Image("bunnyCircle3")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 580, height: 400, alignment: .leading)
            }
            
            Text("Beto sentia que seus instintos eram diferentes. Todos os coelhos repetiam cotidianamente, sabiam a hora em que deveriam acordar comer, plantar procriar, dormir e repetir os ciclos. Mas ele queria o céu, queria sentir-se vivo")
                .foregroundStyle(Color.white)
                .padding(.trailing,300)
                .frame(width: 500, alignment: .center)
                .font(.system(size:16,
                              weight:.bold,
                              design:.serif))
            
            
        }
        
        
        .ignoresSafeArea()
        .fullScreenCover(isPresented:$showNext){
            Page4()
        }
    }
}

#Preview {
    Page3()
}
