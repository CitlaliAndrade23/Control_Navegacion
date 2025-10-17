//
//  molecula_encabezado.swift
//  control_navegacion
//
//  Created by alumno on 9/29/25.
//

import SwiftUI

struct Encabezado: View {
    var publicacion: Publicacion = Publicacion(userId: 1, id: 1, title: "404|" , body: "No encontrado")
    var body: some View {
        HStack{
            /*Image(noticia_presentar.imagen)
                .resizable()
                .scaledToFit()
                .frame(width: 100)
                .clipShape(Circle())*/
            
            VStack{
                HStack{
                    Text(publicacion.title)
                        .lineLimit(1)
                        .fontWeight(.bold)
                        .foregroundStyle(Color.brown)
                    Spacer()
                }
                Spacer()
                
                HStack{
                    Text(publicacion.body)
                        .lineLimit(2)
                    Spacer()
                }
                
            }
            
        }
        .frame(height: 95)
        .padding(10)
        .background(){
            Rectangle()
                .foregroundStyle(Color.pink.opacity(0.2))
                .cornerRadius(10)
               // .padding(-10)
                
        }
        .padding(5)
    }
       
}
#Preview {
    Encabezado()
}
