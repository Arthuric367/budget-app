import Foundation

struct ShortcutData {
    let amount: Double?
    let currency: String?
    let description: String?
    let paymentMethod: String?
}

class ShortcutHandler: ObservableObject {
    @Published var pendingShortcutData: ShortcutData?
    
    /// Entry point for URL Schemes: budget-app://register?amount=100&currency=HKD
    func handleIncomingURL(_ url: URL) {
        guard url.scheme == "budget-app", url.host == "register" else { return }
        
        let components = URLComponents(url: url, resolvingAgainstBaseURL: true)
        let amount = Double(components?.queryItems?.first(where: { $0.name == "amount" })?.value ?? "")
        let currency = components?.queryItems?.first(where: { $0.name == "currency" })?.value
        let description = components?.queryItems?.first(where: { $0.name == "description" })?.value
        let paymentMethod = components?.queryItems?.first(where: { $0.name == "method" })?.value
        
        DispatchQueue.main.async {
            self.pendingShortcutData = ShortcutData(
                amount: amount,
                currency: currency,
                description: description,
                paymentMethod: paymentMethod
            )
        }
    }
}
