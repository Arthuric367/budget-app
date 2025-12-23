import Foundation

class CurrencyService {
    static let shared = CurrencyService()
    
    /// Fetches exchange rate for a pair (e.g. "USDHKD")
    /// In a real app, this would call Yahoo Finance or a similar API.
    func fetchExchangeRate(from base: String, to target: String) async throws -> Double {
        let pair = "\(base)\(target)"
        
        // Mocking Yahoo Finance API Call logic
        // URL(string: "https://query1.finance.yahoo.com/v8/finance/chart/\(pair)=X")
        
        // For demonstration, returning a fixed rate or randomized logic
        if pair == "USDHKD" { return 7.82 }
        if pair == "CNYHKD" { return 1.10 }
        
        return 1.0 // Default
    }
    
    func updateRatesInSupabase() async {
        let supabase = SupabaseManager.shared
        let pairs = ["USDHKD", "CNYHKD", "EURHKD", "JPYHKD"]
        
        for pair in pairs {
            if let rate = try? await fetchExchangeRate(from: String(pair.prefix(3)), to: "HKD") {
                // Save to Supabase
                // try await supabase.updateExchangeRate(pair: pair, rate: rate)
            }
        }
    }
}
