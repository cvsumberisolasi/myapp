class DashboardData {
  final double totalSalesToday;
  final double receivables;
  final double payables;
  final int lowStockCount;
  final List<double> salesLast7Days;

  DashboardData({
    required this.totalSalesToday,
    required this.receivables,
    required this.payables,
    required this.lowStockCount,
    required this.salesLast7Days,
  });
}