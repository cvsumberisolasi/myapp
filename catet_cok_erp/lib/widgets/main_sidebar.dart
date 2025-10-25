import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// ignore: must_be_immutable
class MainSidebar extends StatelessWidget {
  const MainSidebar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
            ),
            child: const Text(
              'CatetCok ERP',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),
          ),
          _buildListTile(
            context,
            title: const Text('Dashboard'),
            icon: Icons.dashboard,
            route: '/',
          ),
           _buildListTile(
            context,
            title: const Text('Kasir'),
            icon: Icons.point_of_sale,
            route: '/pos', // Placeholder route
          ),
           _buildListTile(
            context,
            title: const Text('Penjualan'),
            icon: Icons.shopping_cart,
            route: '/sales',
          ),
           _buildListTile(
            context,
            title: const Text('Pembelian'),
            icon: Icons.store,
            route: '/purchases',
          ),
           _buildListTile(
            context,
            title: const Text('Produk & Stok'),
            icon: Icons.inventory_2,
            route: '/products',
          ),
           _buildListTile(
            context,
            title: const Text('Pengeluaran'),
            icon: Icons.money_off,
            route: '/expenses', // Placeholder route
          ),
           _buildListTile(
            context,
            title: const Text('Kas & Bank'),
            icon: Icons.account_balance_wallet,
            route: '/cash_bank',
          ),
           _buildListTile(
            context,
            title: const Text('Akuntansi'),
            icon: Icons.account_balance,
            route: '/accounting',
          ),
           _buildListTile(
            context,
            title: const Text('Laporan'),
            icon: Icons.bar_chart,
            route: '/reports', // Placeholder route
          ),
           _buildListTile(
            context,
            title: const Text('Autentikasi'),
            icon: Icons.login,
            route: '/auth', // Placeholder route - authentication will likely have a different flow
           enabled: false, // Disable for now as auth will be a different flow
          ),
           _buildListTile(
            context,
            title: const Text('Pengaturan'),
            icon: Icons.settings,
            route: '/settings',
          ),
        ],
      ),
    );
  }

  Widget _buildListTile(
      BuildContext context, {
      required Text title,
      required IconData icon,
      required String route,
      bool enabled = true,
      }) {
 final isSelected = GoRouterState.of(context).uri.toString() == route;

      return ListTile(
 leading: Icon(icon, color: isSelected ? Theme.of(context).colorScheme.primary : null),
 title: title,
 selected: isSelected,
 selectedTileColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
 enabled: enabled,
 onTap: enabled
          ? () {
          Navigator.pop(context); // Close the drawer
          context.go(route);
          }
 : null,
      );
  }
}