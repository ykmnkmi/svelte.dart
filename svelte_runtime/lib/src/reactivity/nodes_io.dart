import 'package:meta/meta.dart';

typedef Node = Object;

@optionalTypeArgs
T getNextSibling<T extends Node?>(Node node) {
  return null as T;
}

void remove(Node node) {}
