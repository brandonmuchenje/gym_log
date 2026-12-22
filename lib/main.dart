import 'package:flutter/material.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Gym Log",
      home: Scaffold(
        appBar: AppBar(title: const Text("Gym Log")),
        body: const Center(child: Text("welcome to your gym log!")),
      ),
    );
  }
}
