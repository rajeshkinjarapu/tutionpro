import 'package:flutter/material.dart';

class ManageMastersScreen extends StatelessWidget {
  const ManageMastersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Master Data Setup'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Classes'),
              Tab(text: 'Batches'),
              Tab(text: 'Subjects'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _MasterList(title: 'Class', items: ['8th', '9th', '10th']),
            _MasterList(title: 'Batch', items: ['Morning', 'Evening']),
            _MasterList(title: 'Subject', items: ['Mathematics', 'Science', 'English']),
          ],
        ),
      ),
    );
  }
}

class _MasterList extends StatelessWidget {
  final String title;
  final List<String> items;

  const _MasterList({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: items.length + 1,
      itemBuilder: (context, index) {
        if (index == items.length) {
          return Padding(
            padding: const EdgeInsets.only(top: 16.0),
            child: FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add),
              label: Text('Add New $title'),
            ),
          );
        }
        return Card(
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant)),
          child: ListTile(
            title: Text(items[index]),
            trailing: IconButton(icon: const Icon(Icons.delete_outline, color: Colors.red), onPressed: () {}),
          ),
        );
      },
    );
  }
}
