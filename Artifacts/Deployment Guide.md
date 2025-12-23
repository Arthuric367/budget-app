# Deployment Guide: Budget & Money Management App

Since your Supabase backend is now ready, follow these steps to deploy the app to your iPhone or a simulator for testing.

## 1. Prepare Xcode Project
1.  **Open Xcode** and select **"Create a new Xcode project"**.
2.  Choose **iOS > App** and click Next.
3.  **Product Name:** `BudgetApp`.
4.  **Interface:** `SwiftUI`.
5.  **Language:** `Swift`.
6.  Save it to your preferred location.

## 2. Add Code Files
Drag and drop the following folders from this workspace into your Xcode project navigator:
*   `ios/Models`
*   `ios/Core`
*   `ios/Views`
*   `ios/Services`

> [!NOTE]
> When prompted, ensure **"Copy items if needed"** is checked and your app target is selected.

## 3. Install Supabase SDK
1.  In Xcode, go to **File > Add Packages**.
2.  Paste this URL into the search bar: `https://github.com/supabase-community/supabase-swift`
3.  Select the package and click **Add Package**.
4.  Wait for the dependencies to resolve.

## 4. Configure URL Scheme (For Shortcuts)
To enable the automated Apple Pay trigger:
1.  In Xcode, select your project in the project navigator.
2.  Go to the **Info** tab.
3.  Expand the **URL Types** section.
4.  Click the **+** button.
5.  **Identifier:** `com.yourname.BudgetApp`
6.  **URL Schemes:** `budget-app`

## 5. Run & Test
1.  **Select Target:** Choose your iPhone or a Simulator (e.g., iPhone 15) from the top toolbar.
2.  **Build & Run:** Press `Cmd + R`.
3.  **Verify Auth:** Since we chose "Anonymous Auth", the app should silently sign you in on the first launch.

### Testing the Shortcut:
1.  Open the **Shortcuts App** on your iPhone.
2.  Go to the **Automation** tab.
3.  Create a new **Personal Automation**.
4.  Select **Transaction** (Apple Pay).
5.  Add action: **Open URLs**.
6.  URL: `budget-app://register?amount=10&currency=HKD&description=Testing`
7.  Run the automation and verify the app opens and pre-fills the form!
