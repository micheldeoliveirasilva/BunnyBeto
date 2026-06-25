//
//  Page4.swift
//  BunnyBeto
//
//  Created by Michel de Oliveira Silva on 08/04/26.
//

import SwiftUI

struct Page4: View {
    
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
                Image("bunnyCircle4")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 580, height: 400, alignment: .leading)
            }
                
                Text("Ao entardecer, o curioso coelho saía de fininho para longe dos outros, caminhava perto da clareira onde observava os limites do bosque. Para todos os coelhos aquele bosque era o mundo inteiro, ele enxergava ao longe apenas as montanhas que isolavam o bosque, e enquanto as contemplava, sentia-se um pouco mais livre.")
                .foregroundStyle(Color.white)
                .padding(.trailing,200)
                .frame(width: 500, height: 300, alignment: .center)
                .font(.system(size:15,
                              weight:.bold,
                              design:.serif,))

        }
        
        
        .ignoresSafeArea()
        .fullScreenCover(isPresented:$showNext){
    Page5()
}    }}

#Preview {
    Page4()
}
