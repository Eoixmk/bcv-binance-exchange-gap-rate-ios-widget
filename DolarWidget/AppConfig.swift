import Foundation

enum AppConfig {
    static let apiBaseURL: String = {
        if let value = Bundle.main.object(forInfoDictionaryKey: "API_BASE_URL") as? String,
           !value.isEmpty {
            return value
        }
        return "https://bcv-binance-exchange-gap-rate.onrender.com"
    }()

    static var ratesURL: URL? {
        URL(string: "\(apiBaseURL)/rates")
    }
}
