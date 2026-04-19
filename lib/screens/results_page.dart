import 'package:flutter/material.dart';
import 'detail_page.dart';

class ResultsPage extends StatelessWidget {
  final List<Map<String, dynamic>> proyectos;
  const ResultsPage({super.key, required this.proyectos});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ranking de Proyectos"), backgroundColor: const Color(0xFF1F4E3A), foregroundColor: Colors.white),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: proyectos.length,
        itemBuilder: (context, i) {
          final p = proyectos[i];
          final int match = p['match'];
          return Card(
            elevation: 5,
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(15),
              title: Text(p['Nombre'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Text("Match: $match%", style: TextStyle(color: match > 70 ? Colors.green : Colors.orange, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  LinearProgressIndicator(value: match / 100, color: const Color(0xFF1F4E3A), backgroundColor: Colors.grey.shade200),
                ],
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(proyecto: p))),
            ),
          );
        },
      ),
    );
  }
}