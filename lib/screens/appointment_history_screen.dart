import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../services/auth_service.dart';

class AppointmentHistoryScreen extends StatelessWidget {
  const AppointmentHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Appointments")),
      body: FutureBuilder(
        future: DBHelper.database.then((db) =>
            db.query('appointments',
                where: 'patientId=?',
                whereArgs: [AuthService.patientId])),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data as List;

          if (data.isEmpty) {
            return Center(child: Text("No Appointments Found"));
          }

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, i) {
              return Card(
                child: ListTile(
                  title: Text(data[i]['doctorName']),
                  subtitle: Text("Date: ${data[i]['date']}"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
