import SwiftUI

import Foundation
 
@Observable

@MainActor

class ControladorGeneral{

    let url_base = "https://jsonplaceholder.typicode.com"

    var usuarios: [Usuario] = []
    private var usuariosPorId: [Int: Usuario] = [:]
    
    var publicaciones: [Publicacion] = []
    var comentarios: [Comentario] = []
    
    var publicacion_actual: Publicacion? = nil

    init(){

        Task{

            await descargar_publicaciones()
            await descargar_usuarios()

        }

    }

    func descargar_publicaciones( ) async {

        guard let publicaciones_descargadas: [Publicacion] = await

                ServicioWeb().descargar_datos(url: "\(url_base)/posts") else {return}

        publicaciones = publicaciones_descargadas

        #if targetEnvironment(simulator)

        try? await Task.sleep(for: .seconds(30))

        #endif

    }
    
   
    
    
    func descargar_usuarios() async {
        guard let lista: [Usuario] = await ServicioWeb()
            .descargar_datos(url: "\(url_base)/users")
        else {return}
        
        usuarios = lista
        usuariosPorId = Dictionary( uniqueKeysWithValues: lista.map {($0.id,$0)})
    }
    
    func nombreUsuario(para userId: Int) -> String {
        usuariosPorId[userId]?.name ?? "Autor desconocido"
    }

    func usuariosPor(userId: Int) -> Usuario? {
        usuariosPorId[userId]
    }
    
   private func _descargar_comentarios(id_publicacion: Int) async{

        guard let comentarios_descargados: [Comentario] = await ServicioWeb().descargar_datos(url: "\(url_base)/posts/\(id_publicacion)/comments")

        else {return}

        comentarios = comentarios_descargados

    }
    func descargar_comentarios(_ id_publicacion: Int){
        Task{
            await _descargar_comentarios(id_publicacion: id_publicacion)
        }
        
    }
    
    func publicacion_seleccionada(_ id: Int){
        for publicacion in publicaciones{
            if publicacion.id == id{
                publicacion_actual = publicacion
                break
            }
        }
        descargar_comentarios(publicacion_actual?.id ?? 0)
    }

}

 
