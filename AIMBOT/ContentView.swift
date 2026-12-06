import SwiftUI

struct ContentView: View {
    @State private var aimbot = false
    @State private var cuello = false
    @State private var pecho = false

    var body: some View {
        VStack(spacing: 25) {
            Text("AIMBOT")
                .font(.largeTitle)
                .fontWeight(.heavy)
                .foregroundColor(.red)

            Text("iOS 15+")
                .foregroundColor(.gray)

            opcion("AIMBOT", estado: $aimbot)
            opcion("AIMBOT CUELLO", estado: $cuello)
            opcion("AIMBOT PECHO", estado: $pecho)

            Text("MODO ENTRENAMIENTO")
                .font(.caption)
                .foregroundColor(.gray)

            Spacer()
        }
        .padding(25)
        .frame(maxWidth: .infinity,
               maxHeight: .infinity)
        .background(Color.black.ignoresSafeArea())
        .preferredColorScheme(.dark)
    }

    func opcion(_ nombre: String,
                estado: Binding<Bool>) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Toggle(nombre, isOn: estado)
                .foregroundColor(.white)
                .tint(.red)

            Text(estado.wrappedValue
                 ? "Opción activada"
                 : "Opción desactivada")
                .foregroundColor(
                    estado.wrappedValue ? .green : .gray
                )
                .font(.caption)
        }
        .padding()
        .background(Color.white.opacity(0.08))
        .cornerRadius(12)
    }
}
