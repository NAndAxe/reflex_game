import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reflex játék',
      home: const MyHomePage(title: 'Reflex játék'),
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
  int _round = 0;
  int _totalTime = 0;
  bool _canClick = false;
  bool _gameRunning = false;
  bool _gameFinished = false;

  late DateTime _startTime;

  void _startGame() {
    setState(() {
      _round = 0;
      _totalTime = 0;
      _gameRunning = true;
      _gameFinished = false;
      _canClick = false;
    });

    _nextRound();
  }

  void _nextRound() async {
    if (_round >= 10) {
      setState(() {
        _gameRunning = false;
        _gameFinished = true;
      });
      return;
    }

    setState(() {
      _canClick = false;
    });

    await Future.delayed(
      Duration(milliseconds: 800 + (DateTime.now().millisecond % 1200)),
    );

    setState(() {
      _canClick = true;
      _startTime = DateTime.now();
    });
  }

  void _handleClick() {
    if (!_canClick) return;

    final reactionTime =
        DateTime.now().difference(_startTime).inMilliseconds;

    setState(() {
      _totalTime += reactionTime;
      _round++;
      _canClick = false;
    });

    _nextRound();
  }

  @override
  Widget build(BuildContext context) {
    int average =
        _round > 0 ? (_totalTime / _round).round() : 0;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Kör: $_round / 10'),
            const SizedBox(height: 10),
            Text(
              'Átlag: $average ms',
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            
            if (!_gameRunning && !_gameFinished)
              ElevatedButton(
                onPressed: _startGame,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(200, 80),
                ),
                child: const Text("Start", style: TextStyle(fontSize: 20)),
              ),

            
            if (_gameRunning)
              ElevatedButton(
                onPressed: _handleClick,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(200, 80),
                ),
                child: Text(
                  _canClick ? "KATTINTS!" : "Várj...",
                  style: const TextStyle(fontSize: 20),
                ),
              ),

            
            if (_gameFinished)
              Column(
                children: [
                  const Text(
                    "VÉGE!",
                    style: TextStyle(
                        fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Eredmény: $average ms",
                    style: const TextStyle(fontSize: 22),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _startGame,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(200, 80),
                    ),
                    child: const Text("Újra", style: TextStyle(fontSize: 20)),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}