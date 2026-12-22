import 'package:flutter/material.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Gym Log',
      home: ExerciseScreen(maxSets: 5),
    );
  }
}

class ExerciseScreen extends StatefulWidget {
  final int maxSets;

  const ExerciseScreen({super.key, this.maxSets = 10});

  @override
  State<ExerciseScreen> createState() => _ExerciseScreenState();
}

class _ExerciseScreenState extends State<ExerciseScreen> {
  int _sets = 0;

  void _addSet() {
    if (_sets < widget.maxSets) {
      setState(() => _sets++);
    }
  }
   void _removeSet() {
    if (_sets > 0) {
      setState(() => _sets--);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gym Log')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SetDisplay(_sets, 'Bench Press'),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _removeSet,
                  child: const Text("Remove set"),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: _addSet, 
                  child: const Text('Add Set')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SetDisplay extends StatelessWidget {
  final int sets;
  final String exerciseName;

  const SetDisplay(this.sets, this.exerciseName, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text('$exerciseName: $sets set(s) ${"💪" * sets}');
  }
}
