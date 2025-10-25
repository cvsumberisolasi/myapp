# CatetCok ERP Blueprint

## Project Overview

CatetCok ERP is a Flutter-based Enterprise Resource Planning (ERP) application designed for small and medium-sized enterprises (SMEs), specifically catering to businesses like CV Sumber Isolasi Mandiri. The application aims to provide a comprehensive system for managing key business operations including accounting, sales, purchases, inventory, and cash flow. The goal is to offer a user-friendly and professional platform that facilitates efficient record-keeping, real-time financial insights, and streamlined workflows across multiple devices (Web, Android, iOS, Windows).

## Features

The application will incorporate the following key features:

1.  **Dashboard Ringkasan:**
    *   Display key performance indicators (KPIs) such as total sales for the day, accounts receivable (piutang), accounts payable (utang), and low stock alerts.
    *   Include a chart visualizing sales trends over the last 7 days.
    *   Implement a professional dark mode theme.

2.  **Modul Penjualan (POS & Manual):**
    *   Functionality to add sales transactions with details like products, quantity, price, discount, and tax.
    *   Option to select payment methods: Cash, Transfer, or Credit (Piutang).
    *   Automated journal entry generation for sales transactions (Debit: Cash/Bank/Accounts Receivable, Credit: Revenue, Debit: Cost of Goods Sold, Credit: Inventory).
    *   Support for printing thermal receipts on 58mm and 80mm paper via Bluetooth, USB, or LAN printers.
    *   Ability to export and print invoices to PDF format.

3.  **Modul Pembelian:**
    *   Record purchase transactions from suppliers, including items, quantity, price, VAT, and due date.
    *   Option to select payment methods: Cash or Credit.
    *   Automated journal entry generation for purchase transactions.
    *   Automatic inventory synchronization to update stock levels.

4.  **Modul Produk & Stok:**
    *   CRUD (Create, Read, Update, Delete) operations for products with fields for SKU, Name, Category, Unit, Purchase Price, Selling Price, Minimum Stock Level, and Warehouse Location.
    *   Import and export product data using CSV or Excel files.
    *   Automated stock card generation with history of stock movements.
    *   Display low stock items on the Dashboard.

5.  **Modul Kas & Bank:**
    *   Record cash and bank receipts and payments.
    *   Facilitate transfers between cash and bank accounts.
    *   Generate automatic cash flow reports (arus kas).
    *   Format reports according to PSAK (Indonesian Financial Accounting Standards) with accrual-based accounting.

6.  **Modul Akuntansi:**
    *   Comprehensive Chart of Accounts (COA) based on PSAK, including Asset, Liability, Equity, Revenue, Cost of Goods Sold, and Operating Expenses.
    *   Automatic journal creation from sales, purchase, and cash transactions.
    *   Generate key financial reports:
        *   Balance Sheet (Neraca)
        *   Income Statement (Laba Rugi)
        *   Cash Flow Statement (Arus Kas)
    *   Ability to export financial reports to PDF.

7.  **Modul Laporan:**
    *   Generate various reports including sales reports by period/customer, purchase reports by period/supplier, stock reports, and cash inflow/outflow reports.
    *   All reports can be saved as PDF files.

8.  **Autentikasi & User Management:**
    *   User authentication (Login and Register) using Firebase Authentication (Email and Password).
    *   Role-based access control with roles such as Admin, Cashier, Warehouse, and Accountant.
    *   Different modules will be accessible based on user roles.

9.  **Fungsi Tambahan:**
    *   PDF generation using `pdf` and `printing` libraries.
    *   Data import via Excel/CSV using `file_picker` and `excel` libraries.
    *   Thermal printing via `blue_thermal_printer` and `esc_pos_utils` plugins.
    *   Data storage using Firebase Firestore for cloud storage and SQLite for local caching (offline mode).
    *   Support for multi-device platforms (Android, iOS, Web, Windows).

## Technology & Structure

*   **Framework:** Flutter 3.x (with null safety)
*   **State Management:** Riverpod or Provider
*   **Database:** Firebase Firestore (cloud) + SQLite (local cache)
*   **PDF Generation:** `pdf`, `printing`
*   **Import/Export Excel:** `excel`, `file_picker`
*   **Printer Integration:** `blue_thermal_printer`, `esc_pos_utils`
*   **Responsive Layout:** Adaptive design for different screen sizes (mobile and web).
*   **Theming:** Modern dark mode with primary colors around #0E0E0E or #1C1C1C.
*   **Localization:** User Interface in Bahasa Indonesia.
*   **Project Structure:**
    *   `lib/`
        *   `main.dart` (application entry point)
        *   `modules/` (contains feature modules)
            *   `dashboard/`
            *   `sales/`
            *   `purchases/`
            *   `products/`
            *   `cash_bank/`
            *   `accounting/`
            *   `reports/`
            *   `auth/`
        *   `widgets/` (reusable UI components)
        *   `utils/` (utility functions and helpers)
        *   `models/` (data models)
        *   `services/` (API calls, database interactions, etc.)

## UI Design

The UI will feature a sidebar navigation on the left for easy access to different modules (Dashboard, Kasir, Penjualan, Pembelian, Produk & Stok, Pengeluaran, Kas & Bank, Akuntansi, Laporan, Pengaturan). The AppBar at the top will display the logged-in user's name and a theme toggle button. The overall design will be clean, professional, and interactive, with a focus on a modern dark mode theme.

## Current Plan

*   **Completed Steps:**
    *   Created the Flutter project "catet_cok_erp".
    *   Added necessary dependencies for core functionalities.
    *   Established a basic directory structure for modules and other components.
*   **Next Steps:**
    *   Set up Firebase for the project (Authentication and Firestore).
    *   Implement basic dark mode functionality and theme switching.
    *   Begin developing the Authentication module (Login and Registration screens).
    *   Start designing and implementing the Dashboard UI.