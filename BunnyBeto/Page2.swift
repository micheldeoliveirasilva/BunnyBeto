//
//  Page2.swift
//  BunnyBeto
//
//  Created by Michel de Oliveira Silva on 08/04/26.
//

import SwiftUI

struct Page2: View {
    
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
                Image("bunnyCircle2")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 580, height: 400, alignment: .leading)
            }

                
                Text("No seu mundo, todos os coelhos eram felizes, dormiam muito, plantavam, comiam. Como parte da sua natureza, eram seres cíclicos. O que mais havia a fazer? Beto não sabia, mas sentia que aquilo não era tudo. ")
                .foregroundStyle(Color.white)
                .padding(.trailing,300)
                .frame(width: 500, height: 600, alignment: .center)
                .font(.system(size:15,
                              weight:.bold,
                              design:.serif))

        }
        .ignoresSafeArea()
        
        .fullScreenCover(isPresented:$showNext){
            Page3()
        }

    }
}
#Preview {
    Page2()
}
