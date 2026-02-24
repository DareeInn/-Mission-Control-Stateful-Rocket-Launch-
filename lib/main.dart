import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;

  //  Dynamic Color Logic
  Color _getColor() {
    if (_counter == 0) {
      return Colors.red;
    } else if (_counter <= 50) {
      return Colors.orange;
    } else {
      return Colors.green;
    }
  }

  //  Ignite
  void _ignite() {
    setState(() {
      _counter = (_counter + 1).clamp(0, 100);
    });
    _checkLaunch();
  }

  // ⬇ Decrement
  void _decrement() {
    setState(() {
      _counter = (_counter - 1).clamp(0, 100);
    });
  }

  //  Reset
  void _reset() {
    setState(() {
      _counter = 0;
    });
  }

  //  Popup at 100
  void _checkLaunch() {
    if (_counter == 100) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("🚀 Launch Successful!"),
          content: const Text("LIFTOFF achieved! Mission complete."),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Close"),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Rocket Launch Controller"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Counter Display
          Center(
            child: Text(
              _counter == 100 ? "🚀 LIFTOFF!" : "$_counter",
              style: TextStyle(
                fontSize: 70,
                fontWeight: FontWeight.bold,
                color: _getColor(),
              ),
            ),
          ),

          const SizedBox(height: 30),

          // 🎚 Slider
          Slider(
            min: 0,
            max: 100,
            value: _counter.toDouble(),
            activeColor: _getColor(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt();
              });
              _checkLaunch();
            },
          ),

          const SizedBox(height: 30),

          //  Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: _ignite,
                child: const Text("Ignite"),
              ),
              ElevatedButton(
                onPressed: _decrement,
                child: const Text("Decrement"),
              ),
              ElevatedButton(
                onPressed: _reset,
                child: const Text("Reset"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
