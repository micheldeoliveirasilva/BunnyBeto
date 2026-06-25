//
//  Page1.swift
//  BunnyBeto
//
//  Created by Michel de Oliveira Silva on 08/04/26.
//

import SwiftUI

struct Page1: View {
    
    @State var showNext: Bool = false
    
    var body: some View {
        
        ZStack {
            Image("forest1")
                .resizable()
                .scaledToFill()
            
            Button {
                print("Clicado")
                var transition = Transaction()
                transition.disablesAnimations = true
                
                withTransaction(transition)
                {
                    showNext = true
                }
                
                
            }
            label: {
                Image("bunnyCircle1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 580, height: 400, alignment: .leading)
            }
            
            VStack {
                Text("Em uma floresta isolada no mais dos longínquos cantos da terra, nasceu um pequeno coelho diferente de todos os outros, asmático, introspectivo, foi nomeado betinho. Ele gostava de carinho.")
                    .foregroundStyle(Color.white)
                    .multilineTextAlignment(.leading)
                    .foregroundStyle(Color.white)
                    .padding(.trailing,300)
                    .frame(width: 500, height: 600, alignment: .leading)
                    .font(.system(size:15,
                                  weight:.bold,
                                  design:.serif))
                
                
            }
            
        }
        .ignoresSafeArea()
        .fullScreenCover(isPresented:$showNext){
            Page2()
        }
    }
}
        
        #Preview {
            Page1()
        }
