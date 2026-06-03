import SwiftUI

struct ContentView: View {
    @State private var viewModel = RatesViewModel()
    @FocusState private var isInputFocused: Bool

    private let today = Date()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    AmountInputView(
                        amount: $viewModel.usdAmountString,
                        isFocused: $isInputFocused,
                        onEdit: viewModel.markEdited,
                        onClear: viewModel.clearAmount
                    )

                    BrechaMetricView(rates: viewModel.rates)

                    ResultsListView(
                        rates: viewModel.rates,
                        amount: viewModel.convertedAmount
                    )

                    ActionButtonsView(
                        isConvertDisabled: viewModel.isConvertDisabled,
                        isLoading: viewModel.isLoading,
                        onConvert: handleConvert,
                        onRefresh: handleRefresh
                    )
                }
                .padding(.vertical)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Brecha cambiaria: \(today.formatted(date: .abbreviated, time: .omitted))")
            .navigationBarTitleDisplayMode(.inline)
            .scrollDismissesKeyboard(.interactively)
            .toolbar {
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button {
                        isInputFocused = false
                    } label: {
                        Label("Cerrar", systemImage: "keyboard.chevron.compact.down")
                            .fontWeight(.semibold)
                    }
                }
            }
            .task {
                viewModel.convert()
                await viewModel.refreshRates()
            }
        }
    }

    private func handleConvert() {
        viewModel.convert()
        isInputFocused = false
    }

    private func handleRefresh() {
        Task { await viewModel.refreshRates() }
    }
}
