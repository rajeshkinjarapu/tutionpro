import 'package:flutter/material.dart';

class StudentDetailsScreen extends StatelessWidget {
  const StudentDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Student Profile'),
          actions: [IconButton(icon: const Icon(Icons.edit), onPressed: () {})],
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Profile'),
              Tab(text: 'Attendance'),
              Tab(text: 'Fees'),
              Tab(text: 'Results'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildProfileTab(theme),
            const Center(child: Text('Attendance History for Aditya')),
            const Center(child: Text('Fee History for Aditya')),
            const Center(child: Text('Exam Results for Aditya')),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileTab(ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(radius: 50, backgroundColor: theme.colorScheme.primaryContainer, child: Text('A', style: TextStyle(fontSize: 40, color: theme.colorScheme.onPrimaryContainer))),
          const SizedBox(height: 16),
          Text('Aditya Verma', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          Text('STU-001', style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 32),
          _buildInfoCard(theme, 'Academic Info', [
            _buildInfoRow('Class', '10th'),
            _buildInfoRow('Batch', 'Morning'),
            _buildInfoRow('Status', 'Active', isStatus: true),
          ]),
          const SizedBox(height: 16),
          _buildInfoCard(theme, 'Parent Details', [
            _buildInfoRow('Parent Name', 'Rajesh Verma'),
            _buildInfoRow('Mobile', '+91 9876543210'),
          ]),
        ],
      ),
    );
  }

  Widget _buildInfoCard(ThemeData theme, String title, List<Widget> children) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: theme.colorScheme.outlineVariant)),
      child: Padding(padding: const EdgeInsets.all(16.0), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)), const Divider(), ...children])),
    );
  }

  Widget _buildInfoRow(String label, String value, {bool isStatus = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          if (isStatus) Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(4)), child: Text(value, style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)))
          else Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
