import SwiftData
import Foundation
import Combine

final class MainViewModel: ObservableObject {
    
    func loadSamples(modelContext: ModelContext) {
        let transaction1 = Transaction(amount: 1000)
        let transaction2 = Transaction(amount: -100)
        
        modelContext.insert(transaction1)
        modelContext.insert(transaction2)
        
        do {
            try modelContext.save()
        } catch {
            
        }
    }
    
    func deleteTransaction(_ indexSet: IndexSet, modelContext: ModelContext, transactions: [Transaction]) {
        for index in indexSet {
            let transaction = transactions[index]
            modelContext.delete(transaction)
        }
        
        do {
            try modelContext.save()
        } catch {
            
        }
    }
    
    func addTransaction(modelContext: ModelContext, path: inout [Transaction]) {
        let transaction = Transaction()
        modelContext.insert(transaction)
        path = [transaction]
    }
}
