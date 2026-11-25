import 'package:csslib/parser.dart';
import 'package:csslib/visitor.dart';
import 'package:source_span/source_span.dart';

const CssAstJsonVisitor _visitor = CssAstJsonVisitor();

Object css(TreeNode node) {
  return node.visit(_visitor) as Map<String, Object?>;
}

final class _CssChildrenCollector extends Visitor {
  final List<TreeNode> _children = <TreeNode>[];

  List<TreeNode> collectPageDeclarations(PageDirective node) {
    _children.clear();
    super.visitPageDirective(node);
    return List<TreeNode>.of(_children);
  }

  List<KeyFrameBlock> collectKeyFrameBlocks(KeyFrameDirective node) {
    _children.clear();

    if (node.name != null) {
      super.visitKeyFrameDirective(node);
    }

    return _children.whereType<KeyFrameBlock>().toList();
  }

  (Expressions?, DeclarationGroup?) collectKeyFrameBlock(KeyFrameBlock node) {
    _children.clear();
    super.visitKeyFrameBlock(node);

    Expressions? selectors;
    DeclarationGroup? declarations;

    for (TreeNode child in _children) {
      if (child is Expressions) {
        selectors = child;
      } else if (child is DeclarationGroup) {
        declarations = child;
      }
    }

    return (selectors, declarations);
  }

  DeclarationGroup? collectFontFaceDeclarations(FontFaceDirective node) {
    _children.clear();
    super.visitFontFaceDirective(node);

    for (TreeNode child in _children) {
      if (child is DeclarationGroup) {
        return child;
      }
    }

    return null;
  }

  Expressions? collectFunctionParams(FunctionTerm node) {
    _children.clear();
    super.visitFunctionTerm(node);

    for (TreeNode child in _children) {
      if (child is Expressions) {
        return child;
      }
    }

    return null;
  }

  List<LiteralTerm> collectGroupTerms(GroupTerm node) {
    _children.clear();
    super.visitGroupTerm(node);
    return _children.whereType<LiteralTerm>().toList();
  }

  @override
  void visitDeclarationGroup(DeclarationGroup node) {
    _children.add(node);
  }

  @override
  void visitMarginGroup(MarginGroup node) {
    _children.add(node);
  }

  @override
  void visitKeyFrameBlock(KeyFrameBlock node) {
    _children.add(node);
  }

  @override
  void visitExpressions(Expressions node) {
    _children.add(node);
  }

  @override
  void visitIdentifier(Identifier node) {}

  @override
  void visitCalcTerm(CalcTerm node) {
    _children.add(node);
  }

  @override
  void visitFunctionTerm(FunctionTerm node) {
    _children.add(node);
  }

  @override
  void visitLiteralTerm(LiteralTerm node) {
    _children.add(node);
  }

  @override
  void visitHexColorTerm(HexColorTerm node) {
    _children.add(node);
  }

  @override
  void visitNumberTerm(NumberTerm node) {
    _children.add(node);
  }

  @override
  void visitUnitTerm(UnitTerm node) {
    _children.add(node);
  }

  @override
  void visitIE8Term(IE8Term node) {
    _children.add(node);
  }
}

final class CssAstJsonVisitor implements VisitorBase {
  const CssAstJsonVisitor();

  Map<String, Object?> _node(
    String className,
    TreeNode node, [
    Map<String, Object?>? fields,
  ]) {
    SourceSpan? span = node.span;

    return <String, Object?>{
      '@class': className,
      '@toString': '$node',
      'start': span?.start.offset,
      'end': span?.end.offset,
      ...?fields,
    };
  }

  Map<String, Object?>? _visit(TreeNode? node) {
    if (node == null) {
      return null;
    }

    return node.visit(this) as Map<String, Object?>;
  }

  List<Map<String, Object?>> _visitList(List<TreeNode> nodes) {
    return <Map<String, Object?>>[for (TreeNode node in nodes) _visit(node)!];
  }

  Object? _value(Object? value) {
    if (value == null || value is bool || value is num || value is String) {
      return value;
    }

    if (value is TreeNode) {
      return _visit(value);
    }

    if (value is BAD_HEX_VALUE) {
      return 'BAD_HEX_VALUE';
    }

    if (value is List<Object?>) {
      return <Object?>[for (Object? item in value) _value(item)];
    }

    return '$value';
  }

  Map<String, Object?> _token(Token token) {
    return <String, Object?>{
      'start': token.start,
      'end': token.end,
      'kind': token.kind,
      'text': token.text,
    };
  }

  Map<String, Object?> _literalTerm(String className, LiteralTerm node) {
    return _node(className, node, <String, Object?>{
      'text': node.text,
      'value': _value(node.value),
    });
  }

  Map<String, Object?> _unitTerm(String className, UnitTerm node) {
    return _node(className, node, <String, Object?>{
      'text': node.text,
      'value': _value(node.value),
      'unit': node.unit,
      'unitName': node.unitToString(),
    });
  }

  Map<String, Object?>? _boxEdge(BoxEdge? box) {
    if (box == null) {
      return null;
    }

    return <String, Object?>{
      'top': box.top,
      'right': box.right,
      'bottom': box.bottom,
      'left': box.left,
    };
  }

  Map<String, Object?> _font(Font font) {
    LineHeight? lineHeight = font.lineHeight;

    return <String, Object?>{
      'size': font.size,
      'family': font.family,
      'weight': font.weight,
      'style': font.style,
      'variant': font.variant,
      'lineHeight': lineHeight == null
          ? null
          : <String, Object?>{
              'height': lineHeight.height,
              'inPixels': lineHeight.inPixels,
            },
    };
  }

  @override
  Map<String, Object?> visitCalcTerm(CalcTerm node) {
    return _node('CalcTerm', node, <String, Object?>{
      'text': node.text,
      'value': _value(node.value),
      'expr': _visit(node.expr),
    });
  }

  @override
  Map<String, Object?> visitCssComment(CssComment node) {
    return _node('CssComment', node, <String, Object?>{
      'comment': node.comment,
    });
  }

  @override
  Map<String, Object?> visitCommentDefinition(CommentDefinition node) {
    return _node('CommentDefinition', node, <String, Object?>{
      'comment': node.comment,
    });
  }

  @override
  Map<String, Object?> visitStyleSheet(StyleSheet node) {
    return _node('StyleSheet', node, <String, Object?>{
      'topLevels': _visitList(node.topLevels),
    });
  }

  @override
  Map<String, Object?> visitNoOp(NoOp node) {
    return _node('NoOp', node);
  }

  @override
  Map<String, Object?> visitTopLevelProduction(TopLevelProduction node) {
    return _node('TopLevelProduction', node);
  }

  @override
  Map<String, Object?> visitDirective(Directive node) {
    return _node('Directive', node, <String, Object?>{
      'isBuiltIn': node.isBuiltIn,
      'isExtension': node.isExtension,
    });
  }

  @override
  Map<String, Object?> visitDocumentDirective(DocumentDirective node) {
    return _node('DocumentDirective', node, <String, Object?>{
      'functions': _visitList(node.functions),
      'groupRuleBody': _visitList(node.groupRuleBody),
    });
  }

  @override
  Map<String, Object?> visitSupportsDirective(SupportsDirective node) {
    return _node('SupportsDirective', node, <String, Object?>{
      'condition': _visit(node.condition),
      'groupRuleBody': _visitList(node.groupRuleBody),
    });
  }

  @override
  Map<String, Object?> visitSupportsConditionInParens(
    SupportsConditionInParens node,
  ) {
    return _node('SupportsConditionInParens', node, <String, Object?>{
      'condition': _visit(node.condition),
    });
  }

  @override
  Map<String, Object?> visitSupportsNegation(SupportsNegation node) {
    return _node('SupportsNegation', node, <String, Object?>{
      'condition': _visit(node.condition),
    });
  }

  @override
  Map<String, Object?> visitSupportsConjunction(SupportsConjunction node) {
    return _node('SupportsConjunction', node, <String, Object?>{
      'conditions': _visitList(node.conditions),
    });
  }

  @override
  Map<String, Object?> visitSupportsDisjunction(SupportsDisjunction node) {
    return _node('SupportsDisjunction', node, <String, Object?>{
      'conditions': _visitList(node.conditions),
    });
  }

  @override
  Map<String, Object?> visitViewportDirective(ViewportDirective node) {
    return _node('ViewportDirective', node, <String, Object?>{
      'name': node.name,
      'declarations': _visit(node.declarations),
    });
  }

  @override
  Map<String, Object?> visitMediaExpression(MediaExpression node) {
    return _node('MediaExpression', node, <String, Object?>{
      'andOperator': node.andOperator,
      'mediaFeature': node.mediaFeature,
      'exprs': _visit(node.exprs),
    });
  }

  @override
  Map<String, Object?> visitMediaQuery(MediaQuery node) {
    return _node('MediaQuery', node, <String, Object?>{
      'unary': node.hasUnary ? node.unary : null,
      'mediaType': node.hasMediaType ? node.mediaType : null,
      'expressions': _visitList(node.expressions),
    });
  }

  @override
  Map<String, Object?> visitMediaDirective(MediaDirective node) {
    return _node('MediaDirective', node, <String, Object?>{
      'mediaQueries': _visitList(node.mediaQueries),
      'rules': _visitList(node.rules),
    });
  }

  @override
  Map<String, Object?> visitHostDirective(HostDirective node) {
    return _node('HostDirective', node, <String, Object?>{
      'rules': _visitList(node.rules),
    });
  }

  @override
  Map<String, Object?> visitPageDirective(PageDirective node) {
    List<TreeNode> declarations = _CssChildrenCollector()
        .collectPageDeclarations(node);

    return _node('PageDirective', node, <String, Object?>{
      'hasIdent': node.hasIdent,
      'hasPseudoPage': node.hasPseudoPage,
      'declarations': _visitList(declarations),
    });
  }

  @override
  Map<String, Object?> visitCharsetDirective(CharsetDirective node) {
    return _node('CharsetDirective', node, <String, Object?>{
      'charEncoding': node.charEncoding,
    });
  }

  @override
  Map<String, Object?> visitImportDirective(ImportDirective node) {
    return _node('ImportDirective', node, <String, Object?>{
      'import': node.import,
      'mediaQueries': _visitList(node.mediaQueries),
    });
  }

  @override
  Map<String, Object?> visitKeyFrameDirective(KeyFrameDirective node) {
    List<KeyFrameBlock> blocks = _CssChildrenCollector().collectKeyFrameBlocks(
      node,
    );

    return _node('KeyFrameDirective', node, <String, Object?>{
      'keyFrameName': node.keyFrameName,
      'name': _visit(node.name),
      'blocks': _visitList(blocks),
    });
  }

  @override
  Map<String, Object?> visitKeyFrameBlock(KeyFrameBlock node) {
    var (Expressions? blockSelectors, DeclarationGroup? declarations) =
        _CssChildrenCollector().collectKeyFrameBlock(node);

    return _node('KeyFrameBlock', node, <String, Object?>{
      'blockSelectors': _visit(blockSelectors),
      'declarations': _visit(declarations),
    });
  }

  @override
  Map<String, Object?> visitFontFaceDirective(FontFaceDirective node) {
    DeclarationGroup? declarations = _CssChildrenCollector()
        .collectFontFaceDeclarations(node);

    return _node('FontFaceDirective', node, <String, Object?>{
      'declarations': _visit(declarations),
    });
  }

  @override
  Map<String, Object?> visitStyletDirective(StyletDirective node) {
    return _node('StyletDirective', node, <String, Object?>{
      'dartClassName': node.dartClassName,
      'rules': _visitList(node.rules),
    });
  }

  @override
  Map<String, Object?> visitNamespaceDirective(NamespaceDirective node) {
    return _node('NamespaceDirective', node, <String, Object?>{
      'prefix': node.prefix,
    });
  }

  @override
  Map<String, Object?> visitVarDefinitionDirective(
    VarDefinitionDirective node,
  ) {
    return _node('VarDefinitionDirective', node, <String, Object?>{
      'def': _visit(node.def),
    });
  }

  @override
  Map<String, Object?> visitMixinDefinition(MixinDefinition node) {
    return _node('MixinDefinition', node, <String, Object?>{
      'name': node.name,
      'definedArgs': _visitList(node.definedArgs),
      'varArgs': node.varArgs,
    });
  }

  @override
  Map<String, Object?> visitMixinRulesetDirective(MixinRulesetDirective node) {
    return _node('MixinRulesetDirective', node, <String, Object?>{
      'name': node.name,
      'definedArgs': _visitList(node.definedArgs),
      'varArgs': node.varArgs,
      'rulesets': _visitList(node.rulesets),
    });
  }

  @override
  Map<String, Object?> visitMixinDeclarationDirective(
    MixinDeclarationDirective node,
  ) {
    return _node('MixinDeclarationDirective', node, <String, Object?>{
      'name': node.name,
      'definedArgs': _visitList(node.definedArgs),
      'varArgs': node.varArgs,
      'declarations': _visit(node.declarations),
    });
  }

  @override
  Map<String, Object?> visitIncludeDirective(IncludeDirective node) {
    return _node('IncludeDirective', node, <String, Object?>{
      'name': node.name,
      'args': <List<Map<String, Object?>>>[
        for (List<Expression> arg in node.args) _visitList(arg),
      ],
    });
  }

  @override
  Map<String, Object?> visitContentDirective(ContentDirective node) {
    return _node('ContentDirective', node);
  }

  @override
  Map<String, Object?> visitRuleSet(RuleSet node) {
    return _node('RuleSet', node, <String, Object?>{
      'selectorGroup': _visit(node.selectorGroup),
      'declarationGroup': _visit(node.declarationGroup),
    });
  }

  @override
  Map<String, Object?> visitDeclarationGroup(DeclarationGroup node) {
    return _node('DeclarationGroup', node, <String, Object?>{
      'declarations': _visitList(node.declarations),
    });
  }

  @override
  Map<String, Object?> visitMarginGroup(MarginGroup node) {
    return _node('MarginGroup', node, <String, Object?>{
      'marginSym': node.margin_sym,
      'declarations': _visitList(node.declarations),
    });
  }

  @override
  Map<String, Object?> visitDeclaration(Declaration node) {
    return _node('Declaration', node, <String, Object?>{
      'property': node.property,
      'expression': _visit(node.expression),
      'dartStyle': _visit(node.dartStyle),
      'important': node.important,
      'isIE7': node.isIE7,
    });
  }

  @override
  Map<String, Object?> visitVarDefinition(VarDefinition node) {
    return _node('VarDefinition', node, <String, Object?>{
      'definedName': node.definedName,
      'expression': _visit(node.expression),
      'important': node.important,
      'isIE7': node.isIE7,
      'badUsage': node.badUsage,
    });
  }

  @override
  Map<String, Object?> visitIncludeMixinAtDeclaration(
    IncludeMixinAtDeclaration node,
  ) {
    return _node('IncludeMixinAtDeclaration', node, <String, Object?>{
      'include': _visit(node.include),
    });
  }

  @override
  Map<String, Object?> visitExtendDeclaration(ExtendDeclaration node) {
    return _node('ExtendDeclaration', node, <String, Object?>{
      'selectors': _visitList(node.selectors),
    });
  }

  @override
  Map<String, Object?> visitSelectorGroup(SelectorGroup node) {
    return _node('SelectorGroup', node, <String, Object?>{
      'selectors': _visitList(node.selectors),
    });
  }

  @override
  Map<String, Object?> visitSelector(Selector node) {
    return _node('Selector', node, <String, Object?>{
      'simpleSelectorSequences': _visitList(node.simpleSelectorSequences),
    });
  }

  @override
  Map<String, Object?> visitSimpleSelectorSequence(
    SimpleSelectorSequence node,
  ) {
    return _node('SimpleSelectorSequence', node, <String, Object?>{
      'combinator': node.combinator,
      'simpleSelector': _visit(node.simpleSelector),
    });
  }

  @override
  Map<String, Object?> visitSimpleSelector(SimpleSelector node) {
    return _node('SimpleSelector', node, <String, Object?>{
      'name': node.name,
      'isWildcard': node.isWildcard,
      'isThis': node.isThis,
    });
  }

  @override
  Map<String, Object?> visitElementSelector(ElementSelector node) {
    return _node('ElementSelector', node, <String, Object?>{
      'name': node.name,
      'isWildcard': node.isWildcard,
      'isThis': node.isThis,
    });
  }

  @override
  Map<String, Object?> visitNamespaceSelector(NamespaceSelector node) {
    return _node('NamespaceSelector', node, <String, Object?>{
      'namespace': node.namespace,
      'isNamespaceWildcard': node.isNamespaceWildcard,
      'nameAsSimpleSelector': _visit(node.nameAsSimpleSelector),
    });
  }

  @override
  Map<String, Object?> visitAttributeSelector(AttributeSelector node) {
    return _node('AttributeSelector', node, <String, Object?>{
      'name': node.name,
      'operatorKind': node.operatorKind,
      'operator': node.matchOperator(),
      'value': _value(node.value),
    });
  }

  @override
  Map<String, Object?> visitIdSelector(IdSelector node) {
    return _node('IdSelector', node, <String, Object?>{'name': node.name});
  }

  @override
  Map<String, Object?> visitClassSelector(ClassSelector node) {
    return _node('ClassSelector', node, <String, Object?>{'name': node.name});
  }

  @override
  Map<String, Object?> visitPseudoClassSelector(PseudoClassSelector node) {
    return _node('PseudoClassSelector', node, <String, Object?>{
      'name': node.name,
    });
  }

  @override
  Map<String, Object?> visitPseudoElementSelector(PseudoElementSelector node) {
    return _node('PseudoElementSelector', node, <String, Object?>{
      'name': node.name,
      'isLegacy': node.isLegacy,
    });
  }

  @override
  Map<String, Object?> visitPseudoClassFunctionSelector(
    PseudoClassFunctionSelector node,
  ) {
    return _node('PseudoClassFunctionSelector', node, <String, Object?>{
      'name': node.name,
      'argument': _visit(node.argument),
    });
  }

  @override
  Map<String, Object?> visitPseudoElementFunctionSelector(
    PseudoElementFunctionSelector node,
  ) {
    return _node('PseudoElementFunctionSelector', node, <String, Object?>{
      'name': node.name,
      'isLegacy': node.isLegacy,
      'expression': _visit(node.expression),
    });
  }

  @override
  Map<String, Object?> visitNegationSelector(NegationSelector node) {
    return _node('NegationSelector', node, <String, Object?>{
      'negationArg': _visit(node.negationArg),
    });
  }

  @override
  Map<String, Object?> visitSelectorExpression(SelectorExpression node) {
    return _node('SelectorExpression', node, <String, Object?>{
      'expressions': _visitList(node.expressions),
    });
  }

  @override
  Map<String, Object?> visitUnicodeRangeTerm(UnicodeRangeTerm node) {
    return _node('UnicodeRangeTerm', node, <String, Object?>{
      'first': node.first,
      'second': node.second,
    });
  }

  @override
  Map<String, Object?> visitLiteralTerm(LiteralTerm node) {
    return _literalTerm('LiteralTerm', node);
  }

  @override
  Map<String, Object?> visitHexColorTerm(HexColorTerm node) {
    return _literalTerm('HexColorTerm', node);
  }

  @override
  Map<String, Object?> visitNumberTerm(NumberTerm node) {
    return _literalTerm('NumberTerm', node);
  }

  @override
  Map<String, Object?> visitUnitTerm(UnitTerm node) {
    return _unitTerm('UnitTerm', node);
  }

  @override
  Map<String, Object?> visitLengthTerm(LengthTerm node) {
    return _unitTerm('LengthTerm', node);
  }

  @override
  Map<String, Object?> visitPercentageTerm(PercentageTerm node) {
    return _literalTerm('PercentageTerm', node);
  }

  @override
  Map<String, Object?> visitEmTerm(EmTerm node) {
    return _literalTerm('EmTerm', node);
  }

  @override
  Map<String, Object?> visitExTerm(ExTerm node) {
    return _literalTerm('ExTerm', node);
  }

  @override
  Map<String, Object?> visitAngleTerm(AngleTerm node) {
    return _unitTerm('AngleTerm', node);
  }

  @override
  Map<String, Object?> visitTimeTerm(TimeTerm node) {
    return _unitTerm('TimeTerm', node);
  }

  @override
  Map<String, Object?> visitFreqTerm(FreqTerm node) {
    return _unitTerm('FreqTerm', node);
  }

  @override
  Map<String, Object?> visitFractionTerm(FractionTerm node) {
    return _literalTerm('FractionTerm', node);
  }

  @override
  Map<String, Object?> visitUriTerm(UriTerm node) {
    return _literalTerm('UriTerm', node);
  }

  @override
  Map<String, Object?> visitResolutionTerm(ResolutionTerm node) {
    return _unitTerm('ResolutionTerm', node);
  }

  @override
  Map<String, Object?> visitChTerm(ChTerm node) {
    return _unitTerm('ChTerm', node);
  }

  @override
  Map<String, Object?> visitRemTerm(RemTerm node) {
    return _unitTerm('RemTerm', node);
  }

  @override
  Map<String, Object?> visitViewportTerm(ViewportTerm node) {
    return _unitTerm('ViewportTerm', node);
  }

  @override
  Map<String, Object?> visitLineHeightTerm(LineHeightTerm node) {
    return _unitTerm('LineHeightTerm', node);
  }

  @override
  Map<String, Object?> visitFunctionTerm(FunctionTerm node) {
    Expressions? params = _CssChildrenCollector().collectFunctionParams(node);

    return _node('FunctionTerm', node, <String, Object?>{
      'text': node.text,
      'value': _value(node.value),
      'params': _visit(params),
    });
  }

  @override
  Map<String, Object?> visitGroupTerm(GroupTerm node) {
    List<LiteralTerm> terms = _CssChildrenCollector().collectGroupTerms(node);

    return _node('GroupTerm', node, <String, Object?>{
      'terms': _visitList(terms),
    });
  }

  @override
  Map<String, Object?> visitItemTerm(ItemTerm node) {
    return _literalTerm('ItemTerm', node);
  }

  @override
  Map<String, Object?> visitIE8Term(IE8Term node) {
    return _literalTerm('IE8Term', node);
  }

  @override
  Map<String, Object?> visitOperatorSlash(OperatorSlash node) {
    return _node('OperatorSlash', node);
  }

  @override
  Map<String, Object?> visitOperatorComma(OperatorComma node) {
    return _node('OperatorComma', node);
  }

  @override
  Map<String, Object?> visitOperatorPlus(OperatorPlus node) {
    return _node('OperatorPlus', node);
  }

  @override
  Map<String, Object?> visitOperatorMinus(OperatorMinus node) {
    return _node('OperatorMinus', node);
  }

  @override
  Map<String, Object?> visitVarUsage(VarUsage node) {
    return _node('VarUsage', node, <String, Object?>{
      'name': node.name,
      'defaultValues': _visitList(node.defaultValues),
    });
  }

  @override
  Map<String, Object?> visitExpressions(Expressions node) {
    return _node('Expressions', node, <String, Object?>{
      'expressions': _visitList(node.expressions),
    });
  }

  @override
  Map<String, Object?> visitBinaryExpression(BinaryExpression node) {
    return _node('BinaryExpression', node, <String, Object?>{
      'op': _token(node.op),
      'x': _visit(node.x),
      'y': _visit(node.y),
    });
  }

  @override
  Map<String, Object?> visitUnaryExpression(UnaryExpression node) {
    return _node('UnaryExpression', node, <String, Object?>{
      'op': _token(node.op),
      'self': _visit(node.self),
    });
  }

  @override
  Map<String, Object?> visitIdentifier(Identifier node) {
    return _node('Identifier', node, <String, Object?>{'name': node.name});
  }

  @override
  Map<String, Object?> visitWildcard(Wildcard node) {
    return _node('Wildcard', node, <String, Object?>{'name': node.name});
  }

  @override
  Map<String, Object?> visitThisOperator(ThisOperator node) {
    return _node('ThisOperator', node, <String, Object?>{'name': node.name});
  }

  @override
  Map<String, Object?> visitNegation(Negation node) {
    return _node('Negation', node, <String, Object?>{'name': node.name});
  }

  @override
  Map<String, Object?> visitDartStyleExpression(DartStyleExpression node) {
    return _node('DartStyleExpression', node, <String, Object?>{
      'priority': node.priority,
    });
  }

  @override
  Map<String, Object?> visitFontExpression(FontExpression node) {
    return _node('FontExpression', node, <String, Object?>{
      'priority': node.priority,
      'font': _font(node.font),
    });
  }

  @override
  Map<String, Object?> visitBoxExpression(BoxExpression node) {
    return _node('BoxExpression', node, <String, Object?>{
      'priority': node.priority,
      'box': _boxEdge(node.box),
    });
  }

  @override
  Map<String, Object?> visitMarginExpression(MarginExpression node) {
    return _node('MarginExpression', node, <String, Object?>{
      'priority': node.priority,
      'box': _boxEdge(node.box),
    });
  }

  @override
  Map<String, Object?> visitBorderExpression(BorderExpression node) {
    return _node('BorderExpression', node, <String, Object?>{
      'priority': node.priority,
      'box': _boxEdge(node.box),
    });
  }

  @override
  Map<String, Object?> visitHeightExpression(HeightExpression node) {
    return _node('HeightExpression', node, <String, Object?>{
      'priority': node.priority,
      'height': _value(node.height),
    });
  }

  @override
  Map<String, Object?> visitPaddingExpression(PaddingExpression node) {
    return _node('PaddingExpression', node, <String, Object?>{
      'priority': node.priority,
      'box': _boxEdge(node.box),
    });
  }

  @override
  Map<String, Object?> visitWidthExpression(WidthExpression node) {
    return _node('WidthExpression', node, <String, Object?>{
      'priority': node.priority,
      'width': _value(node.width),
    });
  }
}
