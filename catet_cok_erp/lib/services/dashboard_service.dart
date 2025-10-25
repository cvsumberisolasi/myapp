import 'package:catet_cok_erp/models/dashboard_data.dart';

class DashboardService {
  Future<DashboardData> fetchDashboardData() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Return dummy data
    return DashboardData(
      totalSalesToday: 2500000.0,
      receivables: 7500000.0,
      payables: 3000000.0,
      lowStockCount: 15,
      salesLast7Days: [1500000, 1800000, 2000000, 2200000, 2100000, 2300000, 2500000],
    );
  }
}