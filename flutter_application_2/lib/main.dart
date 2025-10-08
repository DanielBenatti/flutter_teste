import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aulas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Calendário de aulas'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // CONTADOR ORIGINAL
  int _counter = 0;

  // NOVO: Dia selecionado (padrão: Seg)
  String diaSelecionado = 'Seg';

  // Função usada nos botões
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  // NOVO: Selecionar dia e atualizar o conteúdo
  void _selecionarDia(String dia) {
    setState(() {
      diaSelecionado = dia;
    });
  }

  // NOVO: Lista de horários
  final List<String> horarios = [
    '07:30',
    '08:20',
    '09:10',
    '10:00',
    '10:20',
    '11:10',
    '12:00',
  ];

  // NOVO: Matérias por dia
  final Map<String, List<String>> materiasPorDia = {
    'Seg': ['Geo', 'Geo', 'His', 'Int', 'His', 'GCW', 'GCW'],
    'Ter': ['Port', 'Port', 'TCC', 'Int', 'TCC', 'SW', 'SW'],
    'Qua': ['IOT', 'IOT', 'DDM', 'Int', 'DDM', 'Mat', 'Mat'],
    'Qui': ['CNW', 'CNW', 'Ing', 'Int', 'Ing', 'Esp', 'Esp'],
    'Sex': ['UDIAD', 'UDIAD', 'Port', 'Int', 'Mat', 'Fil', 'Soc'],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start, // ajustado
          children: <Widget>[
            const SizedBox(height: 20),

            // LINHA DE BOTÕES
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () => _selecionarDia('Seg'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    child: const Text("Seg"),
                  ),
                  ElevatedButton(
                    onPressed: () => _selecionarDia('Ter'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    child: const Text("Ter"),
                  ),
                  ElevatedButton(
                    onPressed: () => _selecionarDia('Qua'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    child: const Text("Qua"),
                  ),
                  ElevatedButton(
                    onPressed: () => _selecionarDia('Qui'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    child: const Text("Qui"),
                  ),
                  ElevatedButton(
                    onPressed: () => _selecionarDia('Sex'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    child: const Text("Sex"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // NOVO: HORÁRIOS E MATÉRIAS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: List.generate(horarios.length, (index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 70,
                          child: Text(
                            horarios[index],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            materiasPorDia[diaSelecionado]![index],
                            style: const TextStyle(fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
