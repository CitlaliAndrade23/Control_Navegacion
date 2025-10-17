//
//  ui_navegacion.swift
//  control_navegacion
//
//  Created by Jadzia Gallegos on 29/09/25.
//

import SwiftUI

enum Pestañas{
    case Configuracion
    case Galeria
    case Noticias
    case Inicio
}

struct NavegacionPrincipal: View {
    @State var pestaña_actual: Pestañas = .Inicio
 
    
    var body: some View {
        TabView(selection: $pestaña_actual){
            Tab("Watch now", systemImage: "play", value: .Inicio){
                
                    PantallaInicio()
                
            }
            .badge("STFU")
            
            Tab("Noticias", systemImage: "newspaper", value: .Noticias){
                NavigationStack{
                PantallaNoticias()
            }
                
            }
            
            .badge(noticias.count)
            
            Tab("Galeria", systemImage: "photo", value: .Galeria){
                NavigationStack{
                    PantallaGaleria()
                }
            }
            
            Tab("Configuración", systemImage: "gear", value: .Configuracion){
                NavigationStack{
                    PantallaConfiguracion()
                }
            }
            

        }
    }
}


#Preview {
    
    NavegacionPrincipal()
    
}




