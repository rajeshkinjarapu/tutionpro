import 'package:flutter/material.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  // Mock Data
  final students = [
    {'id': '1', 'name': 'Aditya Verma'},
    {'id': '2', 'name': 'Riya Sharma'},
    {'id': '3', 'name': 'Karan Singh'},
    {'id': '4', 'name': 'Sneha Reddy'},
  ];

  // Store attendance status map
  final Map<String, bool> _attendanceMap = {};

  @override
  void initState() {
    super.initState();
    // Initialize everyone as present by default
    for (var student in students) {
      _attendanceMap[student['id']!] = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mark Attendance'),
        actions: [
          TextButton(
            onPressed: () {
              // TODO: Save Attendance
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Attendance Saved!')));
            },
            child: const Text('SAVE', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: theme.colorScheme.primaryContainer,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Date: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
                  style: TextStyle(fontWeight: FontWeight.bold, color: theme.colorScheme.onPrimaryContainer),
                ),
                Text(
                  'Batch: Morning',
                  style: TextStyle(fontWeight: FontWeight.bold, color: theme.colorScheme.onPrimaryContainer),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: students.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final student = students[index];
                final isPresent = _attendanceMap[student['id']] ?? true;

                return ListTile(
                  title: Text(student['name']!, style: const TextStyle(fontWeight: FontWeight.w600)),
                  trailing: SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(value: true, label: Text('P')),
                      ButtonSegment(value: false, label: Text('A')),
                    ],
                    selected: {isPresent},
                    onSelectionChanged: (Set<bool> newSelection) {
                      setState(() {
                        _attendanceMap[student['id']!] = newSelection.first;
                      });
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
