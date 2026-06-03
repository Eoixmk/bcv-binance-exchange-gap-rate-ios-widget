import SwiftUI

struct ActionButtonsView: View {
    let isConvertDisabled: Bool
    let isLoading: Bool
    let onConvert: () -> Void
    let onRefresh: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            Button(action: onConvert) {
                Text("Convertir")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(isConvertDisabled ? Color.gray.opacity(0.4) : Color.accentColor)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .disabled(isConvertDisabled)

            Button(action: onRefresh) {
                HStack {
                    if isLoading {
                        ProgressView()
                    } else {
                        Image(systemName: "arrow.clockwise")
                    }
                    Text(isLoading ? "Actualizando..." : "Actualizar Tasas")
                }
                .font(.subheadline)
                .foregroundColor(.accentColor)
            }
            .disabled(isLoading)
        }
        .padding(.horizontal)
    }
}
