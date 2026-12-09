import 'package:flutter/material.dart';

enum Operation {
  add('Addition', Icons.add_rounded),
  substract('Subtraction', Icons.remove_rounded),
  multiply('Multiplication', Icons.close_rounded),
  divide('Division', Icons.horizontal_split_rounded);

  final String descriptionOperation;
  final IconData iconOperation;

  const Operation(this.descriptionOperation, this.iconOperation);
}
