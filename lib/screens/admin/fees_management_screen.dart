import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FeesManagementScreen extends StatelessWidget {
  const FeesManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    // Mock Data
    final feeRecords = [
      {'student': 'Aditya Verma', 'month': 'Aug 2026', 'amount': '₹2000', 'status': 'Paid'},
      {'student': 'Riya Sharma', 'month': 'Aug 2026', 'amount': '₹2000', 'status': 'Pending'},
      {'student': 'Karan Singh', 'month': 'Aug 2026', 'amount': '₹1500', 'status': 'Paid'},
    ];

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceVariant.withOpacity(0.3),
      appBar: AppBar(
        title: const Text('Fees Management'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Summary Cards
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(child: _SummaryCard(title: 'Total Collected', amount: '₹3500', color: Colors.green, theme: theme)),
                const SizedBox(width: 16),
                Expanded(child: _SummaryCard(title: 'Pending', amount: '₹2000', color: Colors.orange, theme: theme)),
              ],
            ),
          ),
          
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: feeRecords.length,
              itemBuilder: (context, index) {
                final record = feeRecords[index];
                final isPaid = record['status'] == 'Paid';
                
                return Card(
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: theme.colorScheme.outlineVariant),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: isPaid ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                      child: Icon(
                        isPaid ? Icons.check_circle_outline : Icons.pending_actions,
                        color: isPaid ? Colors.green : Colors.orange,
                      ),
                    ),
                    title: Text(record['student']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('Fee for ${record['month']}'),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(record['amount']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text(
                          record['status']!,
                          style: TextStyle(
                            color: isPaid ? Colors.green : Colors.orange,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    onTap: () {
                      // TODO: View Fee Details or Update Status
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.go('/admin/fees/add');
        },
        icon: const Icon(Icons.add),
        label: const Text('Record Payment'),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String amount;
  final Color color;
  final ThemeData theme;

  const _SummaryCard({
    required this.title,
    required this.amount,
    required this.color,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontSize: 12)),
          const SizedBox(height: 8),
          Text(amount, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
