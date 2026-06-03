import Foundation

protocol RatesServicing: Sendable {
    func fetchRates() async throws -> ExchangeRates
}

enum RatesServiceError: Error {
    case invalidURL
    case invalidResponse
}

struct RatesService: RatesServicing {
    private let session: URLSession
    private let decoder: JSONDecoder

    init(session: URLSession = .shared, decoder: JSONDecoder = JSONDecoder()) {
        self.session = session
        self.decoder = decoder
    }

    func fetchRates() async throws -> ExchangeRates {
        guard let url = AppConfig.ratesURL else {
            throw RatesServiceError.invalidURL
        }

        let (data, response) = try await session.data(from: url)

        if let http = response as? HTTPURLResponse, !(200..<300).contains(http.statusCode) {
            throw RatesServiceError.invalidResponse
        }

        return try decoder.decode(ExchangeRates.self, from: data)
    }
}
