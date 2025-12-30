import 'package:flutter/material.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  final List<String> journals = [
    "Pendakian Gunung Gede",
    "Pendakian Gunung Rinjani",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Jurnal Perjalanan")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            journals.add("Catatan baru");
          });
        },
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: journals.length,
        itemBuilder: (_, i) => Card(
          child: ListTile(
            title: Text(journals[i]),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                setState(() {
                  journals.removeAt(i);
                });
              },
            ),
          ),
        ),
      ),
    );
  }
}
