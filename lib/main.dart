import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "Jours Aléatoires", home: JoursAleatoires());
  }
}

class JoursAleatoires extends StatefulWidget {
  const JoursAleatoires({super.key});

  @override
  State<JoursAleatoires> createState() => _JoursAleatoiresState();
}

class _JoursAleatoiresState extends State<JoursAleatoires> {
  List<String> joursDeLaSemaine = [
    'Lundi',
    'Mardi',
    'Mercredi',
    'Jeudi',
    'Vendredi',
    'Samedi',
    'Dimanche',
  ];
  int indexJourActuel = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Application de Jours Aléatoires"),
        backgroundColor: const Color.fromARGB(255, 248, 109, 155),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const Text(
              "Cliquez pour voir un nouveau jour",
              style: TextStyle(fontSize: 20),
            ),
            Text(
              joursDeLaSemaine[indexJourActuel],
              style: TextStyle(
                fontSize: 40,
                color: Colors.purpleAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  indexJourActuel = Random().nextInt(7);
                });
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              child: Text("Générer un jour"),
            ),
          ],
        ),
      ),
    );
  }
}
