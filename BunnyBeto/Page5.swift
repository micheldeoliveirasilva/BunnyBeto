//
//  Page5.swift
//  BunnyBeto
//
//  Created by Michel de Oliveira Silva on 08/04/26.
//

import SwiftUI

struct Page5: View {
    @State var showNext: Bool = false

    var body: some View {
        ZStack {
            Image("forest3")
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
                Image("bunnyCircle5")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 580, height: 400, alignment: .leading)
            }
            
            Text("Quando a noite chegou, Beto criou coragem para enfrentar o medo e seguir para além do bosque. O medo de enfrentar o desconhecido. Sair do bosque era algo que ninguém nunca tinha feito. Mas ele seria o primeiro")
                .foregroundStyle(Color.white)
                .padding(.leading,20)
                .frame(width: 200, height: 600, alignment: .leading)
                .font(.system(size:16,
                              weight:.bold,
                              design:.serif))
            
        }
        
        
        .ignoresSafeArea()
        .fullScreenCover(isPresented:$showNext){
            Page6()
        }
        
    }}

#Preview {
    Page5()
}
