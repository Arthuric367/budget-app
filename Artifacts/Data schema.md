# Data Schema (Supabase/PostgreSQL)

## 1. Tables

### 1.1 `profiles`
Stores user-specific settings.
- `id`: UUID (Primary Key, linked to `auth.users`)
- `currency_default`: String (e.g., 'HKD')
- `created_at`: Timestamp

### 1.2 `categories`
Hierarchical spending categories.
- `id`: UUID (Primary Key)
- `user_id`: UUID (Foreign Key to `profiles.id`)
- `name`: String (e.g., 'Food')
- `parent_id`: UUID (Self-reference for subcategories)
- `icon`: String (SF Symbol name)
- `color`: String (Hex)

### 1.3 `transactions`
Core spending data.
- `id`: UUID (Primary Key)
- `user_id`: UUID (Foreign Key to `profiles.id`)
- `date`: Date
- `amount`: Numeric
- `currency`: String (e.g., 'HKD', 'USD')
- `category_id`: UUID (Foreign Key to `categories.id`)
- `payment_method`: String (e.g., 'Credit Card', 'Cash')
- `description`: Text
- `remark`: Text
- `image_url`: Text (Supabase Storage path)
- `is_recurring`: Boolean (Default: false)
- `created_at`: Timestamp

### 1.4 `recurring_payments`
Configuration for repeated transactions.
- `id`: UUID (Primary Key)
- `user_id`: UUID (Foreign Key to `profiles.id`)
- `amount`: Numeric
- `currency`: String
- `category_id`: UUID
- `frequency`: Enum ('daily', 'weekly', 'monthly', 'yearly')
- `next_run_date`: Date
- `description`: Text

### 1.5 `exchange_rates`
Cache for fetched rates.
- `pair`: String (Primary Key, e.g., 'USDHKD')
- `rate`: Numeric
- `updated_at`: Timestamp

## 2. Relationships
- **Categories** have a 1:N relationship with **Transactions**.
- **Profiles** own **Categories**, **Transactions**, and **Recurring Payments**.
- **Subcategories** are managed via a `parent_id` recursive relationship in `categories`.
