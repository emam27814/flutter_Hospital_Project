import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class AdminScreen extends StatelessWidget {
  final nameCtrl = TextEditingController();
  final deptCtrl = TextEditingController();

  AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Admin Panel")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameCtrl, decoration: InputDecoration(labelText: "Doctor Name")),
            TextField(controller: deptCtrl, decoration: InputDecoration(labelText: "Department")),
            ElevatedButton(
              onPressed: () async {
                final db = await DBHelper.database;
                await db.insert('doctors', {
                  'name': nameCtrl.text,
                  'department': deptCtrl.text
                });

                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text("Doctor Added")));
              },
              child: Text("Add Doctor"),
            )
          ],
        ),
      ),
    );
  }
}
