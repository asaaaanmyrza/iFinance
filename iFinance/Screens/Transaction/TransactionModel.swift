import Foundation
import SwiftData

@Model
class Transaction {
    var amount: Double
    var date: Date
    var comment: String
    
    init(amount: Double =  0.0, date: Date = .now, comment: String = "") {
        self.date = date
        self.amount = amount
        self.comment = comment
    }
}
