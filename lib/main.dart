import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Generador de Frases',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const QuoteGeneratorPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class QuoteGeneratorPage extends StatefulWidget {
  const QuoteGeneratorPage({super.key});

  @override
  State<QuoteGeneratorPage> createState() => _QuoteGeneratorPageState();
}

class _QuoteGeneratorPageState extends State<QuoteGeneratorPage> {
  final List<String> _quotes = [
    "“El único modo de hacer un gran trabajo es amar lo que haces.” - Steve Jobs",
    "“La vida es lo que pasa mientras estás ocupado haciendo otros planes.” - John Lennon",
    "“El éxito es la suma de pequeños esfuerzos repetidos día tras día.” - Robert Collier",
    "“No cuentes los días, haz que los días cuenten.” - Muhammad Ali",
    "“El futuro pertenece a quienes creen en la belleza de sus sueños.” - Eleanor Roosevelt",
    "“Cree que puedes y ya estás a medio camino.” - Theodore Roosevelt",
    "“La mejor forma de predecir el futuro es crearlo.” - Peter Drucker",
  ];

  String _currentQuote = "";

  @override
  void initState() {
    super.initState();
    _generateQuote();
  }

  void _generateQuote() {
    final random = Random();
    var newIndex = random.nextInt(_quotes.length);

    setState(() {
      _currentQuote = _quotes[newIndex];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Generador de Frases Célebres'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Tu frase del día es:',
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                _currentQuote,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _generateQuote,
              child: const Text('Generar Nueva Frase'),
            ),
          ],
        ),
      ),
    );
  }
}