import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Plantilla Flutter',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // 1. Índice de la pestaña actualmente seleccionada
  int _selectedIndex = 0;

  // 2. Lista de Widgets/Páginas para cada pestaña
  static const List<Widget> _widgetOptions = <Widget>[
    // Contenido para la primera pestaña (Inicio)
    Center(
      child: Placeholder(
        color: Colors.blue,
        strokeWidth: 5.0,
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Text('Placeholder de Inicio', style: TextStyle(fontSize: 20)),
        ),
      ),
    ),

    // Contenido para la segunda pestaña (Búsqueda)
    Center(
      child: Text(
        'Página de Búsqueda',
        style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
      ),
    ),

    // Contenido para la tercera pestaña (Perfil)
    Center(child: Icon(Icons.person, size: 150, color: Colors.teal)),
  ];

  // 3. Función para manejar el toque en una pestaña
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Aplicación con NavBar'),
        backgroundColor: Colors.blueAccent,
      ),

      // 4. El contenido central de la pantalla
      body: _widgetOptions.elementAt(_selectedIndex),

      // 5. La Barra de Navegación Inferior
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Buscar'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
        currentIndex: _selectedIndex, // Pestaña actualmente activa
        selectedItemColor: Colors.amber[800], // Color del ítem seleccionado
        onTap: _onItemTapped, // Manejador de eventos al tocar
      ),
    );
  }
}
