import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class RegisterScreen extends StatelessWidget {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameCtrl, decoration: InputDecoration(labelText: "Name")),
            TextField(controller: emailCtrl, decoration: InputDecoration(labelText: "Email")),
            TextField(controller: passCtrl, decoration: InputDecoration(labelText: "Password")),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: () async {
                final db = await DBHelper.database;
                await db.insert('patients', {
                  'name': nameCtrl.text,
                  'email': emailCtrl.text,
                  'password': passCtrl.text
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Registration Successful")),
                );
                Navigator.pop(context);
              },
              child: Text("Register"),
            )
          ],
        ),
      ),
    );
  }
}
