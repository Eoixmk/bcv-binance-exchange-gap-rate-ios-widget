import WidgetKit
import Foundation

struct RateEntry: TimelineEntry {
    let date: Date
    let rates: ExchangeRates
    let isError: Bool
}

struct RatesTimelineProvider: TimelineProvider {
    static let refreshInterval: TimeInterval = 45 * 60
    static let retryInterval: TimeInterval = 5 * 60

    private let service: RatesServicing

    init(service: RatesServicing = RatesService()) {
        self.service = service
    }

    func placeholder(in context: Context) -> RateEntry {
        RateEntry(date: Date(), rates: .placeholder, isError: false)
    }

    func getSnapshot(in context: Context, completion: @escaping (RateEntry) -> Void) {
        completion(RateEntry(date: Date(), rates: .placeholder, isError: false))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<RateEntry>) -> Void) {
        Task {
            let timeline = await buildTimeline()
            completion(timeline)
        }
    }

    private func buildTimeline() async -> Timeline<RateEntry> {
        let now = Date()
        do {
            let rates = try await service.fetchRates()
            let entry = RateEntry(date: now, rates: rates, isError: false)
            return Timeline(entries: [entry], policy: .after(now.addingTimeInterval(Self.refreshInterval)))
        } catch {
            let entry = RateEntry(date: now, rates: .placeholder, isError: true)
            return Timeline(entries: [entry], policy: .after(now.addingTimeInterval(Self.retryInterval)))
        }
    }
}
