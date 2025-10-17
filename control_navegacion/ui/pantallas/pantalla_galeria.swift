import SwiftUI
 
struct ItemGaleria: Identifiable, Hashable {
    let nombre: String
    var id: String { nombre }
}
 
struct PantallaGaleria: View {
    let items: [ItemGaleria] = (1...12).map { ItemGaleria(nombre: "foto\($0)") }
    private let columnas = [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]
 
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columnas, spacing: 12) {
                    ForEach(items) { item in
                        NavigationLink(value: item) {
                            Image(item.nombre)
                                .resizable()
                                .scaledToFill()
                                .frame(height: 100)
                                .clipped()
                                .cornerRadius(10)
                                .shadow(radius: 2)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Galería")
            .navigationDestination(for: ItemGaleria.self) { item in
                DetalleImagen(item: item)
            }
        }
    }
}
 
struct DetalleImagen: View {
    let item: ItemGaleria
    @Environment(\.dismiss) private var dismiss
 
    var body: some View {
        VStack(spacing: 16) {
            Image(item.nombre)
                .resizable()
                .scaledToFit()
                .padding()
 
            //Volver a la Galería
            Button("Volver a galería") {
                dismiss()
            }
            .buttonStyle(.borderedProminent)
        }
        .navigationTitle("Detalle")
        .navigationBarTitleDisplayMode(.inline)
    }
}


#Preview {
    PantallaGaleria()
}
