import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Counter App',
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(title: 'Flutter Counter App'),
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
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter(){
    setState(() {
      if(_counter>0){
        _counter--;
      }
    });
  }

  void _resetCounter(){
    setState(() {
      _counter=0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text(widget.title),
        titleSpacing: 5,
        toolbarHeight: 70,
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.menu)),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.save)),
          IconButton(onPressed: (){}, icon: Icon(Icons.library_add)),
          IconButton(onPressed: (){}, icon: Icon(Icons.history)),
          SizedBox(width: 10,)
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text(
              'Count: $_counter',
              style: TextStyle(color: Colors.white, fontSize: 25),
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
              onPressed: _incrementCounter,
              child: Icon(Icons.add, color: Colors.white,),
              backgroundColor: Colors.green,
              heroTag: "increment",
              tooltip: "Increment",
          ),
          SizedBox(height: 10,),
          FloatingActionButton(
            onPressed: _decrementCounter,
            child: Icon(Icons.remove, color: Colors.white,),
            backgroundColor: Colors.orange,
            heroTag: "decrement",
            tooltip: "Decrement",
          ),
          SizedBox(height: 10,),
          FloatingActionButton(
            onPressed: _resetCounter,
            child: Icon(Icons.refresh, color: Colors.white,),
            backgroundColor: Colors.red,
            heroTag: "reset",
            tooltip: "Reset",
          ),
          SizedBox(height: 10,),
        ],
      ),
    );
  }
}
