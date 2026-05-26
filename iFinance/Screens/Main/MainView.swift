import SwiftData
import SwiftUI

struct MainView: View {
    @Environment(\.modelContext) var modelContext
    @Query var transactions: [Transaction]
    @State var path: [Transaction] = [Transaction]()
    
    @StateObject var viewModel: MainViewModel = MainViewModel()
    
    var body: some View {
        NavigationStack (path: $path) {
            List {
                ForEach(transactions) { transaction in
                    NavigationLink (value: transaction) {
                        transactionCell(for: transaction)
                    }
                }
                .onDelete() { indexSet in
                    viewModel.deleteTransaction(indexSet, modelContext: modelContext, transactions: transactions)
                }
            }
            .navigationTitle(Text("iFinance"))
            .navigationDestination(for: Transaction.self, destination: TransactionEditView.init)
            .toolbar {
                Button("Load Samples") {
                    viewModel.loadSamples(modelContext: modelContext)
                }
                Button("Add Transaction", systemImage: "plus") {
                    viewModel.addTransaction(modelContext: modelContext, path: &path)
                }
            }
        }
    }
}

extension MainView {
    func transactionCell (for transaction: Transaction) -> some View {
        VStack(alignment: .leading) {
            Text(String(transaction.amount))
            
            Text(transaction.date.formatted(date: .long, time: .shortened))
            
            Text(transaction.comment)
        }
    }
}

#Preview {
    MainView()
}
