import Foundation
import Supabase

class SupabaseManager: ObservableObject {
    static let shared = SupabaseManager()
    
    private let client: SupabaseClient
    
    @Published var currentUser: User?
    @Published var isAuthenticated = false
    
    private init() {
        // Replace with your actual Supabase URL and Anon Key
        let supabaseURL = "https://vicvsnoginjpmnvjuirj.supabase.co"
        let supabaseKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZpY3Zzbm9naW5qcG1udmp1aXJqIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjY0OTM4MzQsImV4cCI6MjA4MjA2OTgzNH0.QXx4tpPNL1joCYC-tYYf4Vk8agyaFEPoqZW08BK3RCU"
        
        self.client = SupabaseClient(supabaseURL: supabaseURL, supabaseKey: supabaseKey)
    }
    
    /// Silent/Anonymous login to fulfill "local-only" feel while having cloud sync.
    func signInAnonymously() async throws {
        // Note: Supabase Swift SDK supports anonymous auth
        // If not directly available in this version, you can tie to device ID
        let response = try await client.auth.signInAnonymously()
        self.currentUser = response.user
        self.isAuthenticated = true
    }
    
    // MARK: - Transactions
    
    func fetchTransactions() async throws -> [Transaction] {
        return try await client.from("transactions")
            .select()
            .order(column: "date", ascending: false)
            .execute()
            .value
    }
    
    func saveTransaction(_ transaction: Transaction) async throws {
        try await client.from("transactions")
            .insert(transaction)
            .execute()
    }
    
    // MARK: - Categories
    
    func fetchCategories() async throws -> [SpendingCategory] {
        return try await client.from("categories")
            .select()
            .execute()
            .value
    }
    
    func saveCategory(_ category: SpendingCategory) async throws {
        try await client.from("categories")
            .insert(category)
            .execute()
    }
    
    // MARK: - Photo Uploads
    
    func uploadReceipt(data: Data, fileName: String) async throws -> String {
        let path = "receipts/\(fileName)"
        _ = try await client.storage
            .from("budget-photos")
            .upload(path: path, file: data)
        
        return client.storage.from("budget-photos").getPublicURL(path: path).absoluteString
    }
}
