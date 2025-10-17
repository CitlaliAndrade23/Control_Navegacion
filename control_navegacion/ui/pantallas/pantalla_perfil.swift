//
//  pantalla_perfil.swift
//  control_navegacion
//
//  Created by alumno on 10/10/25.
//


import SwiftUI
struct PantallaPerfil: View {
    let usuario: Usuario //recibe el usuario completo
    var body: some View {
        
        List {
            Section{
                HStack(spacing: 12){
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 56))
                    VStack(alignment: .leading, spacing: 4){
                        Text(usuario.name).font(.title).bold()
                        Text("@\(usuario.username)").foregroundStyle(.secondary)
                    }
                }
                .padding(.vertical, 4)
                LabeledContent("Correo", value: usuario.email)
            }
        }
        .navigationTitle("Perfil")
        
        
    }
}

#Preview {
    NavigationStack{
        PantallaPerfil(usuario: Usuario(id: 1, name: "Leanne Graham", username: "Bret", email: "Sincere@april.biz"))
    }
}
