import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final Map<String, dynamic> proyecto;
  const DetailPage({super.key, required this.proyecto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ficha Técnica"), backgroundColor: const Color(0xFF1F4E3A), foregroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(proyecto['Nombre'], style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1F4E3A))),
            const Divider(height: 40),
            _row(Icons.rule, "Regla de Negocio", proyecto['Reglas']),
            _row(Icons.settings, "Tecnología", proyecto['Tec']),
            _row(Icons.place, "Zonas", proyecto['Zona']),
            _row(Icons.attach_money, "Presupuesto", proyecto['Presupuesto']),
            _row(Icons.trending_up, "Nivel", proyecto['Nivel']),
            const SizedBox(height: 25),
            const Text("Descripción:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 10),
            Text(proyecto['Detalle'], style: const TextStyle(fontSize: 16, height: 1.5)),
          ],
        ),
      ),
    );
  }
  Widget _row(IconData i, String t, String v) => ListTile(leading: Icon(i, color: Colors.green), title: Text(t), subtitle: Text(v));
}