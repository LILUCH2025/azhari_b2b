import 'package:flutter/material.dart';

class ManageAgencies extends StatelessWidget {
  const ManageAgencies({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> agencies = [
      'وكالة أزهري',
      'وكالة نور',
      'وكالة السفر المميز',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة الوكالات'),
        backgroundColor: Colors.orange,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: agencies.length,
        itemBuilder: (_, index) {
          return Card(
            child: ListTile(
              title: Text(agencies[index]),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.orange),
                    onPressed: () {
                      // تعديل بيانات الوكالة
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      // حذف الوكالة
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add),
        onPressed: () {
          // إضافة وكالة جديدة
        },
      ),
    );
  }
}