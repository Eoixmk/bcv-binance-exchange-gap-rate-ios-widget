import SwiftUI

struct ResultsListView: View {
    let rates: ExchangeRates
    let amount: Double

    var body: some View {
        VStack(spacing: 14) {
            ResultCard(title: "PROMEDIO DEL MERCADO",
                       iconName: "chart.line.uptrend.xyaxis",
                       rate: rates.promedio,
                       total: amount * rates.promedio,
                       tint: .purple)

            ResultCard(title: "BANCO CENTRAL DE VENEZUELA",
                       iconName: "building.columns.fill",
                       rate: rates.bcv,
                       total: amount * rates.bcv,
                       tint: .blue)

            ResultCard(title: "BINANCE P2P (USDT)",
                       iconName: "bitcoinsign.circle.fill",
                       rate: rates.binanceP2P,
                       total: amount * rates.binanceP2P,
                       tint: .orange)
        }
        .padding(.horizontal)
    }
}
