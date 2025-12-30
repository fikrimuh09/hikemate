import 'package:flutter/material.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  final List<Map<String, dynamic>> items = [
    {"name": "Tenda", "checked": false},
    {"name": "Sleeping Bag", "checked": false},
    {"name": "Kompor", "checked": true},
    {"name": "P3K", "checked": false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Checklist Peralatan")),
      body: ListView(
        children: items.map((item) {
          return CheckboxListTile(
            title: Text(item["name"]),
            value: item["checked"],
            onChanged: (val) {
              setState(() {
                item["checked"] = val;
              });
            },
          );
        }).toList(),
      ),
    );
  }
}
