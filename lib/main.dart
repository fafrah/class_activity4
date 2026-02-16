import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stateful Widget',

      theme: ThemeData(primarySwatch: Colors.blue),

      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;
  int _maxLimit = 100;
  int _incrementValue = 1;
  List<int> _history = [];
  TextEditingController _controller = TextEditingController();

  void _incrementCounter() {
    if (_counter >= _maxLimit) {
      _showMaxMessage();
      return;
    }

    setState(() {
      _history.add(_counter);
      _counter += _incrementValue;
      if (_counter > _maxLimit) {
        _counter = _maxLimit;
      }
    });

    if (_counter == 50 || _counter == 100) {
      _showSuccessMessage();
    }
  }

  void _decrementCounter() {
    if (_counter <= 0) return;

    setState(() {
      _history.add(_counter);
      _counter -= 1;
      if (_counter < 0) {
        _counter = 0;
      }
    });
  }

  void _resetCounter() {
    setState(() {
      _history.add(_counter);
      _counter = 0;
    });
  }

  void _undo() {
    if (_history.isNotEmpty) {
      setState(() {
        _counter = _history.removeLast();
      });
    }
  }

  void _showMaxMessage() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Maximum limit reached!")));
  }

  void _showSuccessMessage() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Congratulations!"),
          content: Text("You reached $_counter!"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }

  Color _getColor() {
    if (_counter == 0) {
      return Colors.red;
    } else if (_counter > 50) {
      return Colors.green;
    } else {
      return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stateful Widget')),

      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 20),

            Container(
              color: _getColor(),
              padding: EdgeInsets.all(20),
              child: Text(
                '$_counter',
                style: TextStyle(fontSize: 50.0, color: Colors.white),
              ),
            ),

            Slider(
              min: 0,
              max: 100,
              value: _counter.toDouble(),
              onChanged: (double value) {
                setState(() {
                  _history.add(_counter);
                  _counter = value.toInt();
                });
              },
              activeColor: Colors.blue,
              inactiveColor: Colors.red,
            ),

            Padding(
              padding: EdgeInsets.all(10),
              child: TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Custom Increment Value",
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  int? number = int.tryParse(value);
                  if (number != null && number > 0) {
                    _incrementValue = number;
                  }
                },
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _incrementCounter,
                  child: Text("Increment"),
                ),
                ElevatedButton(
                  onPressed: _decrementCounter,
                  child: Text("Decrement"),
                ),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: _resetCounter, child: Text("Reset")),
                ElevatedButton(onPressed: _undo, child: Text("Undo")),
              ],
            ),

            SizedBox(height: 20),

            Text("History:", style: TextStyle(fontSize: 18)),

            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: _history.length,
              itemBuilder: (context, index) {
                return ListTile(title: Text("Value: ${_history[index]}"));
              },
            ),
          ],
        ),
      ),
    );
  }
}
