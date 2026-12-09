import 'package:task12/color_block.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        home: MyHomePage());
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final ColorBloc _bloc = ColorBloc();

  @override
  void dispose() {
    _bloc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('Bloс with Stream'),
          backgroundColor: Color.fromARGB(255, 31, 145, 38),
          centerTitle: true),
      body: Center(
        child: StreamBuilder<Color>(
          stream: _bloc.outputStateStream,
          initialData: Color.fromARGB(255, 189, 107, 34),
          builder: (context, snapshot) {
            return AnimatedContainer(
              height: 300,
              width: 300,
              duration: Duration(milliseconds: 500),
              decoration: BoxDecoration(
                color: snapshot.data,
                borderRadius: BorderRadius.circular(30),
              ),
            );
          },
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          FloatingActionButton(
            heroTag: 'redButton',
            backgroundColor: Color.fromARGB(255, 31, 145, 38),
            onPressed: () {
              _bloc.inputEventSink.add(ColorEvent.eventRed);
            },
          ),
          SizedBox(width: 10),
          FloatingActionButton(
            heroTag: 'greenButton',
            backgroundColor: Color.fromARGB(255, 189, 107, 34),
            onPressed: () {
              _bloc.inputEventSink.add(ColorEvent.eventGreen);
            },
          ),
        ],
      ),
    );
  }
}
