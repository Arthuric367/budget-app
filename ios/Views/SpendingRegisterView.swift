import SwiftUI
import PhotosUI

struct SpendingRegisterView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var supabase = SupabaseManager.shared
    
    // Form States
    @State private var date = Date()
    @State private var currency = "HKD"
    @State private var amount: String = ""
    @State private var paymentMethod = "Credit Card"
    @State private var description = ""
    @State private var remark = ""
    @State private var selectedCategory: SpendingCategory?
    
    // Photo State
    @State private var selectedItem: PhotosPickerItem?
    @State private var selectedImageData: Data?
    
    let currencies = ["HKD", "USD", "CNY", "EUR", "JPY"]
    let paymentMethods = ["Credit Card", "Cash", "Octopus", "FPS", "AliPay", "WeChat Pay"]
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Transaction Details")) {
                    DatePicker("Date", selection: $date, displayedComponents: .date)
                    
                    Picker("Currency", selection: $currency) {
                        ForEach(currencies, id: \.self) { Text($0) }
                    }
                    
                    HStack {
                        Text("Amount")
                        Spacer()
                        TextField("0.00", text: $amount)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                    }
                }
                
                Section(header: Text("Categorization")) {
                    Picker("Category", selection: $selectedCategory) {
                        Text("Select Category").tag(nil as SpendingCategory?)
                        // Categories from DB will go here
                    }
                    
                    Picker("Payment Method", selection: $paymentMethod) {
                        ForEach(paymentMethods, id: \.self) { Text($0) }
                    }
                }
                
                Section(header: Text("Notes")) {
                    TextField("Description", text: $description)
                    TextField("Remark", text: $remark)
                }
                
                Section(header: Text("Receipt Photo")) {
                    PhotosPicker(selection: $selectedItem, matching: .images) {
                        if let data = selectedImageData, let uiImage = UIImage(data: data) {
                            Image(uiImage: uiImage)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 200)
                        } else {
                            Label("Upload Photo", systemImage: "camera")
                        }
                    }
                    .onChange(of: selectedItem) { newItem in
                        Task {
                            if let data = try? await newItem?.loadTransferable(type: Data.self) {
                                selectedImageData = data
                            }
                        }
                    }
                }
                
                Button(action: saveTransaction) {
                    Text("Register Spending")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.accentColor)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .listRowBackground(Color.clear)
            }
            .navigationTitle("New Spending")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
    
    func saveTransaction() {
        guard let amountValue = Double(amount), let user = supabase.currentUser else { return }
        
        Task {
            var imageUrl: String? = nil
            if let imageData = selectedImageData {
                imageUrl = try? await supabase.uploadReceipt(data: imageData, fileName: "\(UUID().uuidString).jpg")
            }
            
            let transaction = Transaction(
                id: nil,
                userId: user.id,
                date: date,
                amount: amountValue,
                currency: currency,
                categoryId: selectedCategory?.id,
                paymentMethod: paymentMethod,
                description: description,
                remark: remark,
                imageUrl: imageUrl,
                isRecurring: false
            )
            
            try? await supabase.saveTransaction(transaction)
            dismiss()
        }
    }
}
