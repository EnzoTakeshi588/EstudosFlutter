import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Tarefas',
      home: HomeScreen(),
    );
  }
}

//MinhaSegundaAtividade
// Tela Home com 3 botões
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tela Home')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: Text('1 - Texto Centralizado'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TextoCentralizado()),
                );
              },
            ),
            SizedBox(height: 16),
            ElevatedButton(
              child: Text('2 - Contador'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Contador()),
                );
              },
            ),
            SizedBox(height: 16),
            ElevatedButton(
              child: Text('3 - Digitar e Mostrar Nome'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => NomeApp()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// 1 - Texto Centralizado
class TextoCentralizado extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Texto Centralizado')),
      body: Center(
        child: Text(
          'Olá, Flutter!',
          style: TextStyle(fontSize: 28),
        ),
      ),
    );
  }
}

// 2 - Contador
class Contador extends StatefulWidget {
  @override
  _ContadorState createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {
  int _contador = 0;

  void _incrementar() {
    setState(() {
      _contador++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contador')),
      body: Center(
        child: Text(
          '$_contador',
          style: TextStyle(fontSize: 48),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementar,
        child: Icon(Icons.add),
      ),
    );
  }
}

// 3 - Digitar e Mostrar Nome
class NomeApp extends StatefulWidget {
  @override
  _NomeAppState createState() => _NomeAppState();
}

class _NomeAppState extends State<NomeApp> {
  TextEditingController _controller = TextEditingController();
  String _nome = '';

  void _mostrarNome() {
    setState(() {
      _nome = _controller.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Digite seu nome')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Seu nome',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _mostrarNome,
              child: Text('Mostrar Nome'),
            ),
            SizedBox(height: 24),
            Text(
              _nome.isEmpty ? '' : 'bom dia, $_nome!',
              style: TextStyle(fontSize: 28),
            ),
          ],
        ),
      ),
    );
  }
}
