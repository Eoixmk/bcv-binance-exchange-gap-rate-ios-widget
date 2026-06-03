import SwiftUI

struct BrechaMetricView: View {
    let rates: ExchangeRates

    private var tint: Color {
        rates.brechaAbsoluta >= 0 ? .red : .green
    }

    private var absoluteText: String {
        String(format: "%@%.2f Bs.", rates.brechaAbsoluta >= 0 ? "+" : "", rates.brechaAbsoluta)
    }

    private var percentageText: String {
        String(format: "%@%.2f%%", rates.brechaPorcentaje >= 0 ? "+" : "", rates.brechaPorcentaje)
    }

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: "arrow.left.arrow.right.circle.fill")
                .font(.title2)
                .foregroundColor(tint)
                .frame(width: 46, height: 46)
                .background(tint.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 2) {
                Text("BRECHA CAMBIARIA")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(.secondary)
                Text("Binance vs BCV")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text(absoluteText)
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundColor(tint)
                Text(percentageText)
                    .font(.caption2)
                    .fontWeight(.semibold)
                    .foregroundColor(tint)
            }
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal)
    }
}
