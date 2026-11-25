import 'package:analyzer/dart/ast/ast.dart';
import 'package:csslib/visitor.dart';
import 'package:svelte_ast/src/json_mapper/css.dart';
import 'package:svelte_ast/src/json_mapper/dart.dart';

Object? jsonMapper(Object? node) {
  if (node == null) {
    return null;
  }

  if (node is AstNode) {
    return dart(node);
  }

  if (node is TreeNode) {
    return css(node);
  }

  throw UnimplementedError('${node.runtimeType}');
}
