import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemplos Simples',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Atividade2'),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: SingleChildScrollView( // permite rolar caso ultrapasse a tela
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Center(child: Text(
                'Playlist',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
                )),
              const SizedBox(height: 20),
              
              const Text('Texto simples'),
              const SizedBox(height: 20),

              RichText(
                text: const TextSpan(
                  text: 'Olá ',
                  style: TextStyle(color: Colors.black, fontSize: 20),
                  children: [
                    TextSpan(
                      text: 'Flutter!',
                      style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              const Text('📦 Container'),
              Container(
                width: 150,
                height: 100,
                color: Colors.amber,
                child: const Center(child: Text('Container')),
              ),
              const SizedBox(height: 20),

              const Text('↔️ Row'),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.star),
                  SizedBox(width: 10),
                  Text('Estrela'),
                ],
              ),
              const SizedBox(height: 20),

              const Text('↕️ Column'),
              Column(
                children: const [
                  Icon(Icons.arrow_upward),
                  SizedBox(height: 10),
                  Text('Seta para cima'),
                ],
              ),
              const SizedBox(height: 20),

              Image.network('https://via.placeholder.com/150'),
              const Text('🖼️ Image'),
              const SizedBox(height: 20),

              const Text('⭐ Icon'),
              const Icon(
                Icons.favorite,
                color: Colors.red,
                size: 40,
              ),
              const SizedBox(height: 20),

              const Text('🔘 ElevatedButton'),
              ElevatedButton(
                onPressed: () {
                  print('Botão pressionado');
                },
                child: const Text('Clique aqui'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
