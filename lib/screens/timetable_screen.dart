import 'package:flutter/material.dart';

class TimetableScreen extends StatelessWidget {
  const TimetableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isParent = ModalRoute.of(context)?.settings.name?.startsWith('/parent') ?? false;

    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Class Timetable'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Mon'), Tab(text: 'Tue'), Tab(text: 'Wed'),
              Tab(text: 'Thu'), Tab(text: 'Fri'), Tab(text: 'Sat'),
            ],
          ),
        ),
        body: TabBarView(
          children: List.generate(6, (index) {
            return ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                _buildTimetableCard(theme, 'Morning Batch', '09:00 AM - 10:30 AM', 'Mathematics', '10th Class'),
                _buildTimetableCard(theme, 'Evening Batch', '05:00 PM - 06:30 PM', 'Science', '9th Class'),
              ],
            );
          }),
        ),
        floatingActionButton: isParent ? null : FloatingActionButton.extended(
          onPressed: () {},
          icon: const Icon(Icons.add),
          label: const Text('Add Slot'),
        ),
      ),
    );
  }

  Widget _buildTimetableCard(ThemeData theme, String batch, String time, String subject, String className) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: theme.colorScheme.outlineVariant)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: theme.colorScheme.primaryContainer, borderRadius: BorderRadius.circular(8)),
          child: Icon(Icons.schedule, color: theme.colorScheme.onPrimaryContainer),
        ),
        title: Text('$subject ($className)', style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('$batch\n$time'),
        isThreeLine: true,
      ),
    );
  }
}
