import SwiftUI
import SwiftData

@main
struct iFinanceApp: App {
    var body: some Scene {
        WindowGroup {
            MainView()
        }
        .modelContainer(for: Transaction.self)
    }
}
