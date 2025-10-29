import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Material Blue',
      // Define o tema do aplicativo
      theme: ThemeData(
        // Habilita o Material Design 3
        useMaterial3: true,
        // Cria uma paleta de cores completa a partir de uma única cor "semente"
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _controller = TextEditingController();
  String _displayedText = '';

  void _updateText() {
    setState(() {
      _displayedText = _controller.text;
    });
  }

  // É uma boa prática limpar o controller quando o widget é descartado
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Obtém o tema atual para usar suas cores
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        // A cor do AppBar e do texto é definida pelo ColorScheme
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
        title: const Text('App em Tons de Azul'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Campo de texto com estilo Material
              TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  labelText: 'Digite seu texto',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.edit),
                ),
              ),
              const SizedBox(height: 20),
              // Botão que também usa as cores do tema
              ElevatedButton.icon(
                onPressed: _updateText,
                icon: const Icon(Icons.send),
                label: const Text('Exibir'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
              ),
              const SizedBox(height: 40),
              // Texto de exibição com destaque
              Text(
                _displayedText,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.secondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
