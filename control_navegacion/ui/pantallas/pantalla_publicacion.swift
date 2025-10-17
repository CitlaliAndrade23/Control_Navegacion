import SwiftUI
 
struct PantallaPublicacion: View {
    @Environment(ControladorGeneral.self) var controlador
    var publicacion_actual: Publicacion
 
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
 
              
                Text(publicacion_actual.title.capitalized)
                    .font(.title2)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.leading)
                    .padding(.bottom, 4)
 
               
                Group {
                    if let usuario = controlador.usuariosPor(userId: publicacion_actual.userId) {
                        NavigationLink {
                            PantallaPerfil(usuario: usuario)
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: "person.crop.circle.fill")
                                    .font(.system(size: 36))
                                    .foregroundStyle(.blue.opacity(0.8))
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(usuario.name)
                                        .font(.headline)
                                    Text("@\(usuario.username)")
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundStyle(.secondary)
                            }
                            .padding()
                            .background(RoundedRectangle(cornerRadius: 12).fill(Color(.secondarySystemBackground)))
                        }
                        .buttonStyle(.plain)
                    } else {
                        Text("Por: \(controlador.nombreUsuario(para: publicacion_actual.userId))")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                            .task {
                                if controlador.usuarios.isEmpty {
                                    await controlador.descargar_usuarios()
                                }
                            }
                    }
                }
 
               
                VStack(alignment: .leading, spacing: 8) {
                    Text(publicacion_actual.body)
                        .font(.body)
                        .foregroundStyle(.primary)
                        .multilineTextAlignment(.leading)
                }
                .padding()
                .background(RoundedRectangle(cornerRadius: 12).fill(Color(.secondarySystemBackground)))
 
               
                if !controlador.comentarios.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Comentarios")
                            .font(.headline)
                        ForEach(controlador.comentarios) { comentario in
                            VStack(alignment: .leading, spacing: 6) {
                                Text(comentario.name)
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                                Text(comentario.body)
                                    .font(.body)
                                    .foregroundStyle(.secondary)
                            }
                            .padding()
                            .background(RoundedRectangle(cornerRadius: 10)
                                .fill(Color(.tertiarySystemBackground)))
                        }
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Publicación")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            controlador.publicacion_seleccionada(publicacion_actual.id)
        }
        .background(Color(.systemBackground))
    }
}
 
#Preview {
    NavigationStack {
        PantallaPublicacion(
            publicacion_actual: Publicacion(userId: 1, id: 1, title: "Ejemplo de noticia", body: "Texto de ejemplo para ver cómo se muestra la publicación con su autor y comentarios.")
        )
        .environment(ControladorGeneral())
    }
}
