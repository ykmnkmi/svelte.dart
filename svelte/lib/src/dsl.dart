import 'package:svelte_runtime/component.dart';
import 'package:svelte_runtime/dom.dart';
import 'package:web/web.dart';

final class Fragment implements Component {
  new(this.children);

  final List<Component> children;

  @override
  void call(Node anchor) {
    for (Component child in children) {
      child(anchor);
    }
  }
}

abstract base class NodeComponent implements Component {
  @override
  void call(Node anchor) {
    append(anchor, createNode());
  }

  Node createNode();
}

final class TextNode extends NodeComponent {
  new(this.text);

  final String text;

  @override
  Text createNode() {
    return createText(text);
  }
}

base class ElementComponent extends NodeComponent {
  new({required this.tag, this.childrend = const <NodeComponent>[]});

  final String tag;

  final List<Component> childrend;

  @override
  HTMLElement createNode() {
    HTMLElement element = createElement<HTMLElement>(tag);

    if (childrend.isNotEmpty) {
      Comment anchor = createComment();
      append(anchor, element);

      for (Component child in childrend) {
        child(anchor);
      }
    }

    return element;
  }
}

final class H1 extends ElementComponent {
  new({super.childrend}) : super(tag: 'h1');
}
