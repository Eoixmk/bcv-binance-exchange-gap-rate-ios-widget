import SwiftUI

struct DolarWidgetEntryView: View {
    let entry: RateEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            header
            Spacer(minLength: 0)
            promedioBlock
            Spacer(minLength: 0)
            ratesFooter
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
    }

    private var header: some View {
        HStack(spacing: 4) {
            Text("DÓLAR GAP")
                .font(.system(size: 11, weight: .bold))
                .foregroundColor(.secondary)
            Spacer()
            Circle()
                .fill(entry.isError ? Color.red : Color.green)
                .frame(width: 6, height: 6)
        }
    }

    private var promedioBlock: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("PROMEDIO")
                .font(.system(size: 9, weight: .bold))
                .foregroundColor(.secondary)
            HStack(alignment: .firstTextBaseline, spacing: 3) {
                Text(String(format: "%.2f", entry.rates.promedio))
                    .font(.system(size: 32, weight: .black, design: .rounded))
                    .foregroundColor(.primary)
                    .minimumScaleFactor(0.6)
                    .lineLimit(1)
                Text("Bs.")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(.secondary)
            }
        }
    }

    private var ratesFooter: some View {
        HStack(alignment: .bottom, spacing: 8) {
            RateBlock(icon: "building.columns.fill",
                      label: "BCV",
                      value: entry.rates.bcv,
                      tint: .blue,
                      alignment: .leading)
            Spacer()
            RateBlock(icon: "bitcoinsign.circle.fill",
                      label: "BINANCE",
                      value: entry.rates.binanceP2P,
                      tint: .orange,
                      alignment: .trailing)
        }
    }
}

private struct RateBlock: View {
    let icon: String
    let label: String
    let value: Double
    let tint: Color
    let alignment: HorizontalAlignment

    var body: some View {
        VStack(alignment: alignment, spacing: 2) {
            HStack(spacing: 3) {
                Image(systemName: icon)
                    .font(.system(size: 8))
                    .foregroundColor(tint)
                Text(label)
                    .font(.system(size: 9, weight: .bold))
                    .foregroundColor(tint)
            }
            Text(String(format: "%.2f", value))
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .minimumScaleFactor(0.7)
                .lineLimit(1)
        }
    }
}
