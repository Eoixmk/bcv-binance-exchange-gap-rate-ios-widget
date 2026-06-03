import Foundation

struct ExchangeRates: Codable, Equatable {
    let bcv: Double
    let binanceP2P: Double
    let promedio: Double

    enum CodingKeys: String, CodingKey {
        case bcv
        case binanceP2P = "binance_p2p"
        case promedio
    }

    static let placeholder = ExchangeRates(bcv: 55.97, binanceP2P: 57.86, promedio: 56.91)

    var brechaAbsoluta: Double {
        binanceP2P - bcv
    }

    var brechaPorcentaje: Double {
        guard bcv > 0 else { return 0 }
        return (brechaAbsoluta / bcv) * 100
    }
}
