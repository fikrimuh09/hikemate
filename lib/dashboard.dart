import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            Card(
              child: ListTile(
                title: Text("Cuaca & Suhu"),
                subtitle: Text("20°C • Cerah Berawan"),
                trailing: Icon(Icons.wb_sunny),
              ),
            ),
            SizedBox(height: 12),
            Card(
              child: ListTile(
                title: Text("Rute Pendakian"),
                subtitle: Text("Gn. Gede • 10km • 5 jam"),
                trailing: Icon(Icons.map),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
