import 'package:flutter/material.dart';
import 'pages/contatos_page.dart';
import 'pages/notas_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contatos & Notas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _tabAtual = 0;

  final List<Widget> _paginas = const [
    ContatosPage(),
    NotasPage(),
  ];

  final List<String> _titulos = ['Contatos', 'Bloco de Notas'];
  final List<IconData> _icones = [Icons.contacts, Icons.notes];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(_icones[_tabAtual], color: Colors.white),
            const SizedBox(width: 10),
            Text(
              _titulos[_tabAtual],
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 20,
              ),
            ),
          ],
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: _tabAtual == 0
                  ? [const Color(0xFF1565C0), const Color(0xFF0D47A1)]
                  : [const Color(0xFF6A1B9A), const Color(0xFF4A148C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: IndexedStack(
        index: _tabAtual,
        children: _paginas,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabAtual,
        onDestinationSelected: (index) => setState(() => _tabAtual = index),
        backgroundColor: Colors.white,
        elevation: 8,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.contacts_outlined),
            selectedIcon: Icon(Icons.contacts, color: Color(0xFF1565C0)),
            label: 'Contatos',
          ),
          NavigationDestination(
            icon: Icon(Icons.notes_outlined),
            selectedIcon: Icon(Icons.notes, color: Color(0xFF6A1B9A)),
            label: 'Notas',
          ),
        ],
      ),
    );
  }
}
