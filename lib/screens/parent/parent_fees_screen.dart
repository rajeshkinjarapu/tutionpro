import 'package:flutter/material.dart';

class ParentFeesScreen extends StatelessWidget {
  const ParentFeesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fee Receipts')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildReceiptCard(context, month: 'August 2026', amount: '₹2000', status: 'Paid', date: '01 Aug 2026'),
          _buildReceiptCard(context, month: 'September 2026', amount: '₹2000', status: 'Pending', date: 'Due: 05 Sep 2026'),
        ],
      ),
    );
  }

  Widget _buildReceiptCard(BuildContext context, {required String month, required String amount, required String status, required String date}) {
    final isPaid = status == 'Paid';
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant)),
      child: ListTile(
        leading: Icon(isPaid ? Icons.check_circle : Icons.pending, color: isPaid ? Colors.green : Colors.orange),
        title: Text('Fee for $month'),
        subtitle: Text('Amount: $amount\n$date'),
        trailing: isPaid ? TextButton.icon(onPressed: () {}, icon: const Icon(Icons.download), label: const Text('Receipt')) : FilledButton(onPressed: () {}, child: const Text('Pay Now')),
        isThreeLine: true,
      ),
    );
  }
}
