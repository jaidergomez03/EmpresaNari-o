import 'package:flutter/material.dart';
import 'survey_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEFCF5),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 80, bottom: 40, left: 25, right: 25),
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Color(0xFF1F4E3A), Color(0xFF2A6B4E)]),
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
              ),
              child: const Column(
                children: [
                  Icon(Icons.rocket_launch, size: 50, color: Colors.orangeAccent),
                  SizedBox(height: 15),
                  Text("Nariño Conecta", style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                  Text("Innovación Regional", style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            const SizedBox(height: 50),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SurveyPage())),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1F4E3A), minimumSize: const Size(250, 60)),
              child: const Text("COMENZAR ENCUESTA", style: TextStyle(color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }
}