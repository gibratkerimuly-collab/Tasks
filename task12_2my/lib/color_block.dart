import 'dart:async';
import 'package:flutter/material.dart';

enum ColorEvent { eventRed, eventGreen }

class ColorBloc {
  Color _color = Colors.brown;

  final _inputEventController = StreamController<ColorEvent>();
  StreamSink<ColorEvent> get inputEventSink => _inputEventController.sink;

  final _outputStateController = StreamController<Color>();
  Stream<Color> get outputStateStream => _outputStateController.stream;

  void _mapEventToState(ColorEvent event) {
    if (event == ColorEvent.eventRed) {
      _color = Color.fromARGB(255, 31, 145, 38);
    } else if (event == ColorEvent.eventGreen) {
      _color = Color.fromARGB(255, 189, 107, 34);
    } else {
      throw Exception('Wrong Event Type');
    }

    _outputStateController.sink.add(_color);
  }

  ColorBloc() {
    _inputEventController.stream.listen(_mapEventToState);
  }

  void dispose() {
    _inputEventController.close();
    _outputStateController.close();
  }
}
