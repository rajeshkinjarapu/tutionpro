import 'package:flutter/material.dart';

class AddFeePaymentScreen extends StatelessWidget {
  const AddFeePaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Record Payment')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              decoration: const InputDecoration(labelText: 'Select Student (Search)', border: OutlineInputBorder(), prefixIcon: Icon(Icons.search)),
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: const InputDecoration(labelText: 'Fee Month (e.g., Aug 2026)', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            TextFormField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Amount Paid (₹)', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Payment Mode', border: OutlineInputBorder()),
              items: ['Cash', 'UPI', 'Bank Transfer'].map((String mode) {
                return DropdownMenuItem<String>(value: mode, child: Text(mode));
              }).toList(),
              onChanged: (val) {},
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: () {
                // TODO: Save Fee Payment
                Navigator.pop(context);
              },
              style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
              child: const Text('Save Payment & Generate Receipt', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
