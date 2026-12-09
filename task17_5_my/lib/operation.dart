import 'package:flutter/material.dart';

enum Operation {
  add('Add', Icons.add),
  substract('Substracting', Icons.minimize),
  multiply('Multiplication', Icons.cancel_outlined),
  divide('Division', Icons.architecture);

  final String descriptionOperation;
  final IconData iconOperation;

  const Operation(this.descriptionOperation, this.iconOperation);
}