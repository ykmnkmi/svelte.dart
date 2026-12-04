import 'package:svelte/svelte.dart';

Component app() {
  String name = 'world';
  return H1(childrend: <Component>[TextNode('Hello $name!')]);
}
