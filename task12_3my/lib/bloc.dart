import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class ColorEvent {}

class RedColorEvent extends ColorEvent {}
class GreenColorEvent extends ColorEvent {}

class ColorBloc extends Bloc<ColorEvent, Color> {
  ColorBloc() : super(Colors.purple) {
    on<RedColorEvent>((event, emit) => emit(Colors.purple));
    on<GreenColorEvent>((event, emit) => emit(Colors.orange));
  }
  
}
