import SwiftUI
 
struct PantallaConfiguracion: View {
    @State private var modoOscuro = false
    @State private var notificaciones = true
    @State private var sonido = true
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                
                VStack(spacing: 16) {
                    
                    HStack {
                        Image(systemName: "person.circle.fill")
                            .font(.title)
                            .foregroundColor(.blue)
                        Text("Cuenta")
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundColor(.gray)
                    }
                    Divider()
                    
            
                    Toggle(isOn: $modoOscuro) {
                        Label("Modo oscuro", systemImage: "moon.fill")
                            .foregroundColor(.purple)
                    }
                    
                   
                    Toggle(isOn: $notificaciones) {
                        Label("Notificaciones", systemImage: "bell.fill")
                            .foregroundColor(.orange)
                    }
                    
                    
                    Toggle(isOn: $sonido) {
                        Label("Sonido", systemImage: "speaker.wave.2.fill")
                            .foregroundColor(.green)
                    }
                    
                    Divider()
                    
                    
                    HStack {
                        Image(systemName: "info.circle.fill")
                            .font(.title2)
                            .foregroundColor(.cyan)
                        Text("Acerca de la app")
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundColor(.gray)
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(16)
                .shadow(color: .gray.opacity(0.2), radius: 5)
                .padding(.horizontal)
                
                Spacer()
            }
            .navigationTitle("Configuración")
        }
    }
}
 
#Preview {
    PantallaConfiguracion()
}
