import SwiftUI

struct CategorySettingsView: View {
    @StateObject private var supabase = SupabaseManager.shared
    @State private var categories: [SpendingCategory] = []
    @State private var showingAddCategory = false
    
    var body: some View {
        NavigationView {
            List {
                ForEach(categories.filter { $0.parentId == nil }) { parent in
                    DisclosureGroup {
                        ForEach(categories.filter { $0.parentId == parent.id }) { child in
                            HStack {
                                Image(systemName: child.icon)
                                    .foregroundColor(Color(hex: child.color))
                                Text(child.name)
                            }
                        }
                        
                        Button(action: { /* Add subcategory logic */ }) {
                            Label("Add Subcategory", systemImage: "plus.circle")
                                .font(.caption)
                        }
                    } label: {
                        HStack {
                            Image(systemName: parent.icon)
                                .foregroundColor(Color(hex: parent.color))
                                .frame(width: 30)
                            Text(parent.name)
                                .font(.headline)
                        }
                    }
                }
            }
            .navigationTitle("Categories")
            .toolbar {
                Button(action: { showingAddCategory = true }) {
                    Image(systemName: "plus")
                }
            }
            .onAppear(perform: loadCategories)
        }
    }
    
    func loadCategories() {
        Task {
            if let fetched = try? await supabase.fetchCategories() {
                self.categories = fetched
            }
        }
    }
}

// Extension for Hex Colors
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        self.init(.sRGB, red: Double(r) / 255, green: Double(g) / 255, blue: Double(b) / 255, opacity: Double(a) / 255)
    }
}
