//
//  Page7.swift
//  BunnyBeto
//
//  Created by Michel de Oliveira Silva on 10/04/26.
//

import SwiftUI

struct Page7: View {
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
                .padding(.bottom, 300)
             .frame(width: 500, height: 600)
            
            Image("touchbunny2")
                .resizable()
                .scaledToFit()
                .frame(height: 150)
                .padding(.leading)

            Button() {
                print("iniciado")
                showNext = true
                
            }
            label: {
                                
                Image("bunnyCircle1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 500, height: 500)
                    

            }
            
            
            .fullScreenCover(isPresented:$showNext){
                Page1()
            }
        }
    }
}

#Preview {
    Page7()
}
