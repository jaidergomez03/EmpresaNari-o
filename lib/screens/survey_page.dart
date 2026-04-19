import 'package:flutter/material.dart';
import '../data/proyectos_data.dart';
import 'results_page.dart';

class SurveyPage extends StatefulWidget {
  const SurveyPage({super.key});

  @override
  State<SurveyPage> createState() => _SurveyPageState();
}

class _SurveyPageState extends State<SurveyPage> {
  int step = 0;
  String? selCadena, selZona, selPres;

  // Cadenas únicas del Excel
  final List<String> cadenas = ["Cuy", "Papa", "Café", "Fique", "Panela", "Cacao", "Turismo", "Coco", "Pesca", "Palma", "Lácteos", "Quinua", "Cuero"];

  // Función para obtener CIUDADES QUE PRODUCEN la cadena seleccionada
  List<String> getCiudadesPorCadena() {
    if (selCadena == null) return [];
    
    // Filtramos proyectos que pertenecen a la cadena elegida
    var proyectosFiltrados = ProyectosData.listaCompleta
        .where((p) => p['Cadena'].toString().trim() == selCadena);
    
    // Extraemos las zonas, las separamos por comas y limpiamos espacios
    Set<String> ciudadesUnicas = {};
    for (var p in proyectosFiltrados) {
      List<String> zonas = p['Zona'].toString().split(',');
      for (var z in zonas) {
        ciudadesUnicas.add(z.trim());
      }
    }
    return ciudadesUnicas.toList()..sort();
  }

  void finalizarEncuesta() {
    // 1. FILTRO EXCLUSIVO POR CADENA
    List<Map<String, dynamic>> filtrados = ProyectosData.listaCompleta
        .where((p) => p['Cadena'].toString().trim() == selCadena)
        .toList();

    // 2. CÁLCULO DE SIMILITUD (MATCH)
    List<Map<String, dynamic>> ranking = filtrados.map((p) {
      int score = 40; // Base por cadena
      if (p['Zona'].toString().contains(selZona!)) score += 30;
      
      String contexto = (p['Reglas'] + p['Presupuesto']).toString().toLowerCase();
      if (contexto.contains(selPres!.toLowerCase())) score += 30;

      return {...p, 'match': score};
    }).toList();

    ranking.sort((a, b) => (b['match'] as int).compareTo(a['match'] as int));

    Navigator.push(context, MaterialPageRoute(builder: (_) => ResultsPage(proyectos: ranking)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFB2C9BF),
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF1F4E3A)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white, 
            borderRadius: BorderRadius.circular(30),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20)],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("PASO ${step + 1} DE 3", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
              const SizedBox(height: 20),
              
              if (step == 0) _selector("¿Qué cadena productiva?", cadenas, selCadena, (v) {
                setState(() {
                  selCadena = v;
                  selZona = null; // Reiniciamos zona si cambia la cadena
                });
              }),
              
              if (step == 1) _selector("Ciudades que producen $selCadena:", getCiudadesPorCadena(), selZona, (v) {
                setState(() => selZona = v);
              }),
              
              if (step == 2) _selector("¿Nivel de presupuesto?", ["Bajo", "Medio", "Alto"], selPres, (v) => setState(() => selPres = v)),
              
              const SizedBox(height: 30),
              Row(
                children: [
                  if (step > 0) Expanded(child: OutlinedButton(onPressed: () => setState(() => step--), child: const Text("ATRÁS"))),
                  const SizedBox(width: 10),
                  Expanded(flex: 2, child: ElevatedButton(
                    onPressed: (selCadena != null && step == 0) || (selZona != null && step == 1) || (selPres != null && step == 2)
                        ? () => step < 2 ? setState(() => step++) : finalizarEncuesta() : null,
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1F4E3A)),
                    child: Text(step < 2 ? "SIGUIENTE" : "VER MATCH", style: const TextStyle(color: Colors.white)),
                  )),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _selector(String t, List<String> ops, String? s, ValueChanged<String> onS) {
    return Column(children: [
      Text(t, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1F4E3A))),
      const SizedBox(height: 15),
      if (ops.isEmpty) const Text("Selecciona primero una cadena", style: TextStyle(color: Colors.red)),
      Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.center, 
        children: ops.map((o) => ChoiceChip(label: Text(o), selected: s == o, onSelected: (sel) => onS(o))).toList()),
    ]);
  }
}