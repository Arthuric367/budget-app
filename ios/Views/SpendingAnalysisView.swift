import SwiftUI
import Charts

struct SpendingAnalysisView: View {
    @StateObject private var supabase = SupabaseManager.shared
    @State private var transactions: [Transaction] = []
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // 1. Monthly Trend Chart
                    VStack(alignment: .leading) {
                        Text("Monthly Trend")
                            .font(.headline)
                        
                        Chart {
                            ForEach(monthlyData) { data in
                                LineMark(
                                    x: .value("Month", data.month),
                                    y: .value("Amount", data.total)
                                )
                                .interpolationMethod(.catmullRom)
                                .foregroundStyle(Color.blue.gradient)
                                
                                AreaMark(
                                    x: .value("Month", data.month),
                                    y: .value("Amount", data.total)
                                )
                                .foregroundStyle(Color.blue.opacity(0.1).gradient)
                            }
                        }
                        .frame(height: 200)
                    }
                    .padding()
                    .background(RoundedRectangle(cornerRadius: 15).fill(Color(.systemBackground)).shadow(radius: 2))
                    
                    // 2. Category Breakdown Chart
                    VStack(alignment: .leading) {
                        Text("Spending by Category")
                            .font(.headline)
                        
                        Chart {
                            ForEach(categoryData) { data in
                                BarMark(
                                    x: .value("Amount", data.total),
                                    y: .value("Category", data.categoryName)
                                )
                                .foregroundStyle(by: .value("Category", data.categoryName))
                            }
                        }
                        .frame(height: 300)
                    }
                    .padding()
                    .background(RoundedRectangle(cornerRadius: 15).fill(Color(.systemBackground)).shadow(radius: 2))
                }
                .padding()
            }
            .navigationTitle("Analysis")
            .onAppear(perform: loadData)
        }
    }
    
    func loadData() {
        Task {
            if let fetched = try? await supabase.fetchTransactions() {
                self.transactions = fetched
            }
        }
    }
    
    // Internal helper data structures
    struct MonthlySpending: Identifiable {
        let id = UUID()
        let month: String
        let total: Double
    }
    
    struct CategorySpending: Identifiable {
        let id = UUID()
        let categoryName: String
        let total: Double
    }
    
    private var monthlyData: [MonthlySpending] {
        // Group transactions by month and sum amounts
        // Simple mock transformation for logic demonstration
        return [
            MonthlySpending(month: "Oct", total: 4500),
            MonthlySpending(month: "Nov", total: 3800),
            MonthlySpending(month: "Dec", total: 5200)
        ]
    }
    
    private var categoryData: [CategorySpending] {
        // Group transactions by category and sum amounts
        return [
            CategorySpending(categoryName: "Food", total: 2000),
            CategorySpending(categoryName: "Transport", total: 800),
            CategorySpending(categoryName: "Shopping", total: 1500),
            CategorySpending(categoryName: "Bill", total: 900)
        ]
    }
}
