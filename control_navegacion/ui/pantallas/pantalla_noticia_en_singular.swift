//
//  pantalla_noticia_en_singular.swift
//  control_navegacion
//
//  Created by alumno on 10/1/25.
//

import SwiftUI

struct PantallaNota: View {
    @State var noticia: Noticia
    
    var body: some View {
        ScrollView{
            VStack(alignment: .leading, spacing: 12){
                Image(noticia.imagen)
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                
                Text(noticia.titular)
                    .font(.title2)
                    .bold()
                
                Text(noticia.cuerpo)
                    .font(.body)
                    .multilineTextAlignment(.leading)
                
                Spacer(minLength: 0)
                
            }
            .padding()
        }
        
        .navigationTitle("Noticias")
        .navigationBarTitleDisplayMode(.inline)
    }
            
        }
    

#Preview {
    PantallaNota(noticia: noticias[3])
}
