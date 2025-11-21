import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int counter = 0;
  Color textColor = Colors.black;

  Color getRandomColor() {
    Random r = Random();
    return Color.fromARGB(
      255,
      r.nextInt(256),
      r.nextInt(256),
      r.nextInt(256),
    );
  }

  void increment() {
    setState(() {
      counter++;
      textColor = getRandomColor();
    });
  }

  void decrement() {
    setState(() {
      counter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: '/',
      routes: {
        '/': (context) => MainMenu(counter: counter, textColor: textColor),
        '/increment': (context) => IncrementPage(
              counter: counter,
              color: textColor,
              onIncrement: increment,
            ),
        '/decrement': (context) => DecrementPage(
              counter: counter,
              onDecrement: decrement,
            ),
      },
    );
  }
}


class MainMenu extends StatelessWidget {
  final int counter;
  final Color textColor;

  const MainMenu({super.key, required this.counter, required this.textColor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Main Menu")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Current Value:"),
            Text(
              "$counter",
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: textColor),
            ),
            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/increment'),
              child: const Text("Go to Increment Page"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/decrement'),
              child: const Text("Go to Decrement Page"),
            ),
          ],
        ),
      ),
    );
  }
}


class IncrementPage extends StatelessWidget {
  final int counter;
  final Color color;
  final VoidCallback onIncrement;

  const IncrementPage({
    super.key,
    required this.counter,
    required this.color,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Increment Page")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Counter Value:"),
            Text(
              "$counter",
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: color),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: onIncrement,
              child: const Text("Increment"),
            ),
          ],
        ),
      ),
    );
  }
}


class DecrementPage extends StatelessWidget {
  final int counter;
  final VoidCallback onDecrement;

  const DecrementPage({
    super.key,
    required this.counter,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Decrement Page")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Counter Value:"),
            Text(
              "$counter",
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: onDecrement,
              child: const Text("Decrement"),
            ),
          ],
        ),
      ),
    );
  }
}
