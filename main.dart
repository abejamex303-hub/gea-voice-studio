import 'package:flutter/material.dart';

void main() => runApp(const GeaVoiceApp());

class GeaVoiceApp extends StatelessWidget {
  const GeaVoiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    const gold = Color(0xFFC8B47A);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GEA Voice Studio',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101512),
        colorScheme: ColorScheme.fromSeed(
          seedColor: gold,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ('Texto a voz', Icons.record_voice_over_outlined),
      ('Mis voces', Icons.graphic_eq),
      ('Conversión de voz', Icons.tune),
      ('Transcripción', Icons.subtitles_outlined),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('GEA VOICE STUDIO')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 24),
          const Text('ESTUDIO DE VOZ CON IA',
              style: TextStyle(color: Color(0xFFC8B47A), letterSpacing: 2)),
          const SizedBox(height: 14),
          const Text('Tu voz, tu creatividad.',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          const Text('Creá audio, transcribí y administrá tus perfiles de voz.'),
          const SizedBox(height: 28),
          for (final item in items)
            Card(
              child: ListTile(
                leading: Icon(item.$2, color: const Color(0xFFC8B47A)),
                title: Text(item.$1),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
            ),
        ],
      ),
    );
  }
}
