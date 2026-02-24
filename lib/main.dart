import 'package:flutter/material.dart';
import 'package:flutter_application_5/pages/pagina02.dart';

// Nota: He eliminado el import de 'pagina02.dart' para que el código 
// funcione en un solo archivo, definiendo la clase aquí mismo.

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Opcional: para limpiar la vista
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Página 01: Navegando :D'),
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Home',
            ),
            ElevatedButton(
              child: const Text("Ir a la página 02"),
              onPressed: () {
                // Navegación a la Página 02 (image_35f971.png)
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Pagina02()),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}

