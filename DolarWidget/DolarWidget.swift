import WidgetKit
import SwiftUI

@main
struct DolarWidget: Widget {
    let kind: String = "DolarWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: RatesTimelineProvider()) { entry in
            DolarWidgetEntryView(entry: entry)
                .containerBackground(.background, for: .widget)
        }
        .contentMarginsDisabled()
        .configurationDisplayName("Monitor de Brecha")
        .description("Muestra el promedio real entre el BCV y Binance P2P.")
        .supportedFamilies([.systemSmall])
    }
}
