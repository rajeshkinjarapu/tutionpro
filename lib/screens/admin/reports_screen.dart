import 'package:flutter/material.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Reports & Analytics')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildReportCard(
            theme,
            title: 'Revenue Overview',
            icon: Icons.attach_money,
            color: Colors.green,
            content: 'Total Collected: ₹45,000\nPending: ₹12,000',
          ),
          const SizedBox(height: 16),
          _buildReportCard(
            theme,
            title: 'Attendance Analytics',
            icon: Icons.bar_chart,
            color: Colors.blue,
            content: 'Average Monthly Attendance: 85%\nLowest Attendance Batch: Evening',
          ),
          const SizedBox(height: 16),
          _buildReportCard(
            theme,
            title: 'Student Growth',
            icon: Icons.trending_up,
            color: Colors.purple,
            content: 'Total Students: 120\nNew Admissions this month: 5',
          ),
        ],
      ),
    );
  }

  Widget _buildReportCard(ThemeData theme, {required String title, required IconData icon, required Color color, required String content}) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: theme.colorScheme.outlineVariant)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(backgroundColor: color.withOpacity(0.1), child: Icon(icon, color: color)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(content, style: theme.textTheme.bodyMedium?.copyWith(height: 1.5)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
