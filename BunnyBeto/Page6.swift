//
//  Page6.swift
//  BunnyBeto
//
//  Created by Michel de Oliveira Silva on 08/04/26.
//

import SwiftUI

struct Page6: View {

    @State var showNext: Bool = false
  @State var bunnyCircle = "bunnyCircle1"
    
    var body: some View {
        ZStack {
                
            Image("forest3")
                .resizable()
                .scaledToFill()
            
            Image(bunnyCircle)
                .resizable()
                .scaledToFit()
                .frame(width: 580, height: 400, alignment: .leading)
                .onAppear(perform: {
                    
                    var index = 0
                    
                    Timer.scheduledTimer(withTimeInterval: 0.4, repeats: true) {
                        _ in
                        
                        bunnyCircle = "bunnyCircle\(index)"
                        
                        index += 1
                        
                        if(index > 6) {
                            index = 1
                        }
                        
                    }
                }
                          )
            
                        
            VStack {
                Text("Ao sair da floresta, Beto percebe que sua vida finalmente começou")
                    .foregroundStyle(Color.white)
                    .padding(.trailing,200)
                    .frame(width: 365, height: 200, alignment: .leading)
                    .font(.system(size:15,
                                  weight:.bold,
                                  design:.serif))
                
            }
            
        }
        
        .ignoresSafeArea()
        .fullScreenCover(isPresented:$showNext){
            Page1()
        }           }}

#Preview {
    Page6()
}
