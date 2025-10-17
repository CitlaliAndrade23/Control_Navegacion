import SwiftUI
 
struct PantallaNoticias: View {
    @Environment(ControladorGeneral.self) var controlador
 
    var body: some View {
        NavigationStack {
            if controlador.publicaciones.isEmpty {
                VStack(spacing: 10) {
                    ProgressView()
                    Text("Cargando noticias...")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color(.systemBackground))
            } else {
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(controlador.publicaciones) { publicacion in
                            NavigationLink {
                                PantallaPublicacion(publicacion_actual: publicacion)
                            } label: {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text(publicacion.title.capitalized)
                                        .font(.headline)
                                        .foregroundStyle(.primary)
                                        .lineLimit(2)
 
                                    Text(controlador.nombreUsuario(para: publicacion.userId))
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
 
                                    Text(publicacion.body)
                                        .font(.footnote)
                                        .foregroundStyle(.secondary)
                                        .lineLimit(3)
                                }
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color(.secondarySystemBackground))
                                )
                            }
                            .buttonStyle(.plain)
                            .shadow(color: .black.opacity(0.05), radius: 2, y: 1)
                        }
                    }
                    .padding()
                }
                .background(Color(.systemBackground))
                .navigationTitle("Noticias")
            }
        }
    }
}
 
#Preview {
    PantallaNoticias()
        .environment(ControladorGeneral())
}
