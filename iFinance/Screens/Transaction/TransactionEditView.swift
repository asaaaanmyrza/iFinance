import SwiftUI
import SwiftData

struct TransactionEditView: View {
    @Bindable var transaction: Transaction
    var body: some View {
        Form {
            TextField("Amount", value: $transaction.amount, format: .number)
                .keyboardType(.decimalPad)
            DatePicker("Date", selection: $transaction.date, displayedComponents: .date)
            TextField("Comment", text: $transaction.comment, axis: .vertical)
        }
    }
}

#Preview {
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Transaction.self, configurations: config)
        let example = Transaction(amount: 2500, date: .now, comment: "Перекус в Popeyes")
        return TransactionEditView(transaction: example)
            .modelContainer(container)
    } catch {
        fatalError("Failed to create model")
    }
}
