import Foundation
import Observation

@MainActor
@Observable
final class RatesViewModel {
    private(set) var rates: ExchangeRates = .placeholder
    private(set) var convertedAmount: Double = 0
    private(set) var isLoading: Bool = false
    private(set) var hasUserEdited: Bool = false

    var usdAmountString: String = "1" {
        didSet {
            if usdAmountString.contains("-") {
                usdAmountString = usdAmountString.replacingOccurrences(of: "-", with: "")
            }
        }
    }

    private let service: RatesServicing

    init(service: RatesServicing = RatesService()) {
        self.service = service
    }

    func markEdited() {
        hasUserEdited = true
    }

    func clearAmount() {
        usdAmountString = ""
        hasUserEdited = false
    }

    var isConvertDisabled: Bool {
        if usdAmountString.isEmpty { return true }
        guard let amount = Double(usdAmountString) else { return true }
        if hasUserEdited { return false }
        return amount == 0 || amount == 1
    }

    func convert() {
        let amount = Double(usdAmountString) ?? 0
        convertedAmount = max(0, amount)
        hasUserEdited = false
    }

    func refreshRates() async {
        isLoading = true
        defer { isLoading = false }
        do {
            rates = try await service.fetchRates()
            convert()
        } catch {
            // Keep last known rates on failure
        }
    }
}
