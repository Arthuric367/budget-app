# Project Functional Design: iOS Budget & Money Management

## 1. Overview
A modern, polished iOS application designed for effortless personal finance tracking, featuring manual registration, automated iOS Shortcut integration, and insightful data analysis.

## 2. Core Features

### 2.1 Spending Register
*   **Manual Entry:** Detailed input form for transactions.
    *   **Fields:** Date (default: Today), Currency (default: HKD), Amount, Payment Method (Credit Card, Cash, etc.), Description, and Remarks.
    *   **Attachment:** Support for uploading/capturing a photo (receipts) via camera or gallery.
*   **Automatic Registration (iOS Shortcut):**
    *   **Trigger:** Apple Pay transaction automation.
    *   **Flow:** When a payment is made, a Shortcut triggers, captures transaction data, and redirects the user to the App's "Categorize" screen.
    *   **Auto-population:** Currency, amount, and payment method are pre-filled.

### 2.2 Configuration & Settings
*   **Category Management:** Hierarchical structure (e.g., *Food > Breakfast*, *Transport > Taxi*).
*   **Recurring Payments:** Set up payments that repeat daily, weekly, monthly, or yearly.
*   **Currency & Exchange Rates:**
    *   Auto-fetch exchange rates (e.g., from Yahoo Finance or a similar API).
    *   Support for multiple currency registration.

### 2.3 Spending Analysis
*   **Visualizations:**
    *   **Line/Bar Charts:** Visualizing spending trends over time.
    *   **Breakdown:** Categorical analysis by month.
*   **Details:** Drill-down views for specific months or categories.

### 2.4 iOS Widget
*   **Today's Spending:** A glanceable summary of the current day's total expenses on the iOS Home Screen.

## 3. Technical Architecture
*   **Platform:** iOS (Native SwiftUI recommended).
*   **Backend:** Supabase (PostgreSQL, Authentication, and Storage).
*   **External APIs:** Yahoo Finance (via third-party API or web scraping logic) for exchange rates.

## 4. User Experience (UX)
*   **Style:** Simple, modern, and polished.
*   **Navigation:** Intuitive tab-based or sidebar navigation.
*   **Feedback:** Micro-animations for transaction confirmation and data loading.
