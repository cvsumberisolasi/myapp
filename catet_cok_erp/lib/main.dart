import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:go_router/go_router.dart';
import 'package:catet_cok_erp/modules/dashboard/dashboard_screen.dart';
import 'package:catet_cok_erp/widgets/main_sidebar.dart';
import 'package:catet_cok_erp/modules/accounting/accounting_screen.dart';
import 'package:catet_cok_erp/modules/reports/reports_screen.dart';
import 'package:catet_cok_erp/modules/auth/auth_screen.dart';
import 'package:catet_cok_erp/modules/sales/sales_screen.dart';
import 'package:catet_cok_erp/modules/products/products_screen.dart';
import 'package:catet_cok_erp/modules/cash_bank/cash_bank_screen.dart';
import 'package:catet_cok_erp/modules/purchases/purchases_screen.dart';
import 'package:catet_cok_erp/modules/settings/settings_screen.dart';
import 'package:catet_cok_erp/utils/theme_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Configure GoRouter
  GoRouter get _router => GoRouter(
        initialLocation: '/',
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => MainLayoutScreen(
              title: 'Dashboard',
              body: DashboardScreen(),
            ),
          ),
          GoRoute(
            path: '/sales',
            builder: (context, state) => MainLayoutScreen(
              title: 'Penjualan',
              body: SalesScreen(),
            ),
          ),
          GoRoute(
            path: '/purchases',
            builder: (context, state) => MainLayoutScreen(
              title: 'Pembelian',
              body: PurchasesScreen(),
            ),
          ),
           GoRoute(
            path: '/products',
            builder: (context, state) => MainLayoutScreen(
              title: 'Produk & Stok',
              body: ProductsScreen(),
            ),
          ),
           GoRoute(
            path: '/reports',
            builder: (context, state) => MainLayoutScreen(
              title: 'Laporan',
              body: ReportsScreen(),
            ),
          ),
           GoRoute(
            path: '/settings',
            builder: (context, state) => MainLayoutScreen(
              title: 'Pengaturan',
              body: SettingsScreen(),
            ),
          ),
           GoRoute(
            path: '/cash_bank',
            builder: (context, state) => MainLayoutScreen(
              title: 'Kas & Bank',
              body: CashBankScreen(),
            ),
          ),
           GoRoute(
            path: '/accounting',
            builder: (context, state) => MainLayoutScreen(
              title: 'Akuntansi',
              body: AccountingScreen(),
            ),
          ),
          // Add other routes for your modules here
        ],
      );

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp.router(
      routerConfig: _router,
      title: 'CatetCok ERP',
      themeMode: themeProvider.themeMode,
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light().copyWith(
        textTheme: GoogleFonts.poppinsTextTheme(
          ThemeData.light().textTheme,
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
        textTheme: GoogleFonts.poppinsTextTheme(
          ThemeData.dark().textTheme,
        ),
      ),
    );
  }
}

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({
    super.key,
    required this.title,
    required this.body,
  });

  final String title;
  final Widget body;

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MainSidebar(), // Add the sidebar here
      body: widget.body, // Display the body widget for the current route
    );
  }
}
