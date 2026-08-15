import 'package:flutter/material.dart';

class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isActive = true;
  DateTime? joiningDate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Add Student')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Student Information', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Student ID (e.g., STU-001)', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Student Name', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(decoration: const InputDecoration(labelText: 'Class (e.g., 10th)', border: OutlineInputBorder())),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(decoration: const InputDecoration(labelText: 'Batch (e.g., Morning)', border: OutlineInputBorder())),
                  ),
                ],
              ),
              
              const SizedBox(height: 24),
              Text('Parent & Contact Information', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Parent Name', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),
              TextFormField(
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Mobile Number', border: OutlineInputBorder()),
              ),
              
              const SizedBox(height: 24),
              Text('Additional Details', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              
              ListTile(
                title: const Text('Joining Date'),
                subtitle: Text(joiningDate == null ? 'Select Date' : '${joiningDate!.day}/${joiningDate!.month}/${joiningDate!.year}'),
                trailing: const Icon(Icons.calendar_month),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(color: theme.colorScheme.outlineVariant),
                ),
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                  );
                  if (date != null) setState(() => joiningDate = date);
                },
              ),
              const SizedBox(height: 16),
              
              SwitchListTile(
                title: const Text('Student is Active'),
                value: isActive,
                onChanged: (val) => setState(() => isActive = val),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(color: theme.colorScheme.outlineVariant),
                ),
              ),
              
              const SizedBox(height: 32),
              FilledButton(
                onPressed: () {
                  // TODO: Save student logic
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Student Added Successfully')));
                  Navigator.pop(context);
                },
                style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                child: const Text('Save Student', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
