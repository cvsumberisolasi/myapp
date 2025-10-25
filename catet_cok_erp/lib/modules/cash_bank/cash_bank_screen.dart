import 'package:flutter/material.dart';

class CashBankScreen extends StatelessWidget {
  const CashBankScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cash and Bank'),
      ),
      body: const Center(
        child: Text('Cash and Bank Screen'),
      ),
    );
  }
}