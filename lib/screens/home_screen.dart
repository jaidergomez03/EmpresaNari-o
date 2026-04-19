import 'package:flutter/material.dart';
import 'survey_page.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage('https://images.unsplash.com/photo-1542601906990-b4d3fb778b09?q=80&w=2026'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(color: Colors.black.withOpacity(0.55)),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  const Icon(Icons.rocket_launch_rounded, size: 85, color: Colors.white),
                  const SizedBox(height: 25),
                  const Text("Nariño Conecta", textAlign: TextAlign.center, 
                    style: TextStyle(color: Colors.white, fontSize: 45, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 15),
                  const Text("Impulsando la tecnología en el campo nariñense.", 
                    textAlign: TextAlign.center, style: TextStyle(color: Colors.white70, fontSize: 18)),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SurveyPage())),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1F4E3A),
                      minimumSize: const Size(double.infinity, 65),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(35)),
                    ),
                    child: const Text("COMENZAR ENCUESTA", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                  ),
                  const SizedBox(height: 60),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}