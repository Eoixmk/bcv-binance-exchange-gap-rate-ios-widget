import SwiftUI

struct AmountInputView: View {
    @Binding var amount: String
    var isFocused: FocusState<Bool>.Binding
    let onEdit: () -> Void
    let onClear: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Monto a Calcular (USD)")
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(.secondary)

            HStack(spacing: 12) {
                Image(systemName: "dollarsign.circle.fill")
                    .foregroundColor(.green)
                    .font(.title2)

                TextField("0.00", text: $amount)
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .keyboardType(.numberPad)
                    .focused(isFocused)
                    .submitLabel(.done)
                    .onChange(of: amount) { _, _ in
                        onEdit()
                    }

                if !amount.isEmpty {
                    Button {
                        onClear()
                        isFocused.wrappedValue = true
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.secondary)
                    }
                }
            }
            .padding()
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isFocused.wrappedValue ? Color.accentColor : Color(.separator),
                            lineWidth: isFocused.wrappedValue ? 2 : 1)
            )
        }
        .padding(.horizontal)
    }
}
