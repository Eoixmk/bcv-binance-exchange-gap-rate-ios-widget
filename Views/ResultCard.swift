import SwiftUI
import UIKit

struct ResultCard: View {
    let title: String
    let iconName: String
    let rate: Double
    let total: Double
    let tint: Color

    private var totalText: String {
        String(format: "%.2f Bs.", total)
    }

    private var totalAmountText: String {
        String(format: "%.2f", total)
    }

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: iconName)
                .font(.title2)
                .foregroundColor(tint)
                .frame(width: 46, height: 46)
                .background(tint.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(.secondary)
                Text(String(format: "Tasa: %.2f Bs.", rate))
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Text(totalText)
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundColor(.primary)
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .contentShape(RoundedRectangle(cornerRadius: 12))
        .contextMenu {
            Button {
                UIPasteboard.general.string = totalAmountText
            } label: {
                Label("Copiar monto", systemImage: "doc.on.doc")
            }
        }
    }
}
