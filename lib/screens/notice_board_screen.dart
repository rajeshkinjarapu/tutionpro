import 'package:flutter/material.dart';

class NoticeBoardScreen extends StatelessWidget {
  const NoticeBoardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isParent = ModalRoute.of(context)?.settings.name?.startsWith('/parent') ?? false;

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceVariant.withOpacity(0.3),
      appBar: AppBar(title: const Text('Notice Board')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildNoticeCard(theme, 'Independence Day Holiday', 'Tomorrow (15th Aug) will be a holiday for all batches.', '14 Aug 2026', Icons.campaign, Colors.blue),
          _buildNoticeCard(theme, 'Term 1 Exam Schedule', 'Exams will start from 1st September. Please check the timetable.', '10 Aug 2026', Icons.event_note, Colors.orange),
        ],
      ),
      floatingActionButton: isParent ? null : FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: const Text('New Notice'),
      ),
    );
  }

  Widget _buildNoticeCard(ThemeData theme, String title, String msg, String date, IconData icon, Color color) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: theme.colorScheme.outlineVariant)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(backgroundColor: color.withOpacity(0.1), child: Icon(icon, color: color)),
                const SizedBox(width: 12),
                Expanded(child: Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold))),
              ],
            ),
            const SizedBox(height: 12),
            Text(msg, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 12),
            Text(date, style: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
