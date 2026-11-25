import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/token.dart';
import 'package:analyzer/dart/ast/visitor.dart';

const DartAstJsonVisitor _visitor = DartAstJsonVisitor();

Object dart(AstNode node) {
  return node.accept(_visitor)!;
}

final class DartAstJsonVisitor
    extends ThrowingAstVisitor<Map<String, Object?>> {
  const DartAstJsonVisitor();

  Map<String, Object?> _node(
    String className,
    AstNode node, [
    Map<String, Object?>? fields,
  ]) {
    return <String, Object?>{
      '@class': className,
      '@toString': '$node',
      'start': node.offset,
      'end': node.end,
      ...?fields,
    };
  }

  Map<String, Object?> _annotated(
    String className,
    AnnotatedNode node,
    Map<String, Object?> fields,
  ) {
    return _node(className, node, <String, Object?>{
      'documentationComment': _visit(node.documentationComment),
      'metadata': _visitList(node.metadata),
      ...fields,
    });
  }

  Map<String, Object?>? _visit(AstNode? node) {
    return node?.accept(this);
  }

  List<Map<String, Object?>> _visitList(List<AstNode> nodes) {
    return <Map<String, Object?>>[
      for (AstNode node in nodes) node.accept(this)!,
    ];
  }

  Map<String, Object?>? _token(Token? token) {
    if (token == null) {
      return null;
    }

    return <String, Object?>{
      'start': token.offset,
      'end': token.end,
      'type': '${token.type}',
      'lexeme': token.lexeme,
    };
  }

  List<Map<String, Object?>> _tokenList(List<Token> tokens) {
    return <Map<String, Object?>>[for (Token token in tokens) _token(token)!];
  }

  @override
  Map<String, Object?> visitAdjacentStrings(AdjacentStrings node) {
    return _node('AdjacentStrings', node, <String, Object?>{
      'strings': _visitList(node.strings),
    });
  }

  @override
  Map<String, Object?> visitAnnotation(Annotation node) {
    return _node('Annotation', node, <String, Object?>{
      'atSign': _token(node.atSign),
      'name': _visit(node.name),
      'typeArguments': _visit(node.typeArguments),
      'period': _token(node.period),
      'constructorName': _visit(node.constructorName),
      'arguments': _visit(node.arguments),
    });
  }

  @override
  Map<String, Object?> visitArgumentList(ArgumentList node) {
    return _node('ArgumentList', node, <String, Object?>{
      'leftParenthesis': _token(node.leftParenthesis),
      'arguments': _visitList(node.arguments),
      'rightParenthesis': _token(node.rightParenthesis),
    });
  }

  @override
  Map<String, Object?> visitAsExpression(AsExpression node) {
    return _node('AsExpression', node, <String, Object?>{
      'expression': _visit(node.expression),
      'asOperator': _token(node.asOperator),
      'type': _visit(node.type),
    });
  }

  @override
  Map<String, Object?> visitAssertInitializer(AssertInitializer node) {
    return _node('AssertInitializer', node, <String, Object?>{
      'assertKeyword': _token(node.assertKeyword),
      'leftParenthesis': _token(node.leftParenthesis),
      'condition': _visit(node.condition),
      'comma': _token(node.comma),
      'message': _visit(node.message),
      'rightParenthesis': _token(node.rightParenthesis),
    });
  }

  @override
  Map<String, Object?> visitAssertStatement(AssertStatement node) {
    return _node('AssertStatement', node, <String, Object?>{
      'assertKeyword': _token(node.assertKeyword),
      'leftParenthesis': _token(node.leftParenthesis),
      'condition': _visit(node.condition),
      'comma': _token(node.comma),
      'message': _visit(node.message),
      'rightParenthesis': _token(node.rightParenthesis),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitAssignedVariablePattern(
    AssignedVariablePattern node,
  ) {
    return _node('AssignedVariablePattern', node, <String, Object?>{
      'name': _token(node.name),
    });
  }

  @override
  Map<String, Object?> visitAssignmentExpression(AssignmentExpression node) {
    return _node('AssignmentExpression', node, <String, Object?>{
      'leftHandSide': _visit(node.leftHandSide),
      'operator': _token(node.operator),
      'rightHandSide': _visit(node.rightHandSide),
    });
  }

  @override
  Map<String, Object?> visitAwaitExpression(AwaitExpression node) {
    return _node('AwaitExpression', node, <String, Object?>{
      'awaitKeyword': _token(node.awaitKeyword),
      'expression': _visit(node.expression),
    });
  }

  @override
  Map<String, Object?> visitBinaryExpression(BinaryExpression node) {
    return _node('BinaryExpression', node, <String, Object?>{
      'leftOperand': _visit(node.leftOperand),
      'operator': _token(node.operator),
      'rightOperand': _visit(node.rightOperand),
    });
  }

  @override
  Map<String, Object?> visitBlock(Block node) {
    return _node('Block', node, <String, Object?>{
      'leftBracket': _token(node.leftBracket),
      'statements': _visitList(node.statements),
      'rightBracket': _token(node.rightBracket),
    });
  }

  @override
  Map<String, Object?> visitBlockClassBody(BlockClassBody node) {
    return _node('BlockClassBody', node, <String, Object?>{
      'leftBracket': _token(node.leftBracket),
      'members': _visitList(node.members),
      'rightBracket': _token(node.rightBracket),
    });
  }

  @override
  Map<String, Object?> visitBlockEnumBody(BlockEnumBody node) {
    return _node('BlockEnumBody', node, <String, Object?>{
      'leftBracket': _token(node.leftBracket),
      'constants': _visitList(node.constants),
      'semicolon': _token(node.semicolon),
      'members': _visitList(node.members),
      'rightBracket': _token(node.rightBracket),
    });
  }

  @override
  Map<String, Object?> visitBlockFunctionBody(BlockFunctionBody node) {
    return _node('BlockFunctionBody', node, <String, Object?>{
      'keyword': _token(node.keyword),
      'star': _token(node.star),
      'block': _visit(node.block),
    });
  }

  @override
  Map<String, Object?> visitBooleanLiteral(BooleanLiteral node) {
    return _node('BooleanLiteral', node, <String, Object?>{
      'literal': _token(node.literal),
      'value': node.value,
    });
  }

  @override
  Map<String, Object?> visitBreakStatement(BreakStatement node) {
    return _node('BreakStatement', node, <String, Object?>{
      'breakKeyword': _token(node.breakKeyword),
      'label': _visit(node.label),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitCascadeExpression(CascadeExpression node) {
    return _node('CascadeExpression', node, <String, Object?>{
      'target': _visit(node.target),
      'cascadeSections': _visitList(node.cascadeSections),
    });
  }

  @override
  Map<String, Object?> visitCaseClause(CaseClause node) {
    return _node('CaseClause', node, <String, Object?>{
      'caseKeyword': _token(node.caseKeyword),
      'guardedPattern': _visit(node.guardedPattern),
    });
  }

  @override
  Map<String, Object?> visitCastPattern(CastPattern node) {
    return _node('CastPattern', node, <String, Object?>{
      'pattern': _visit(node.pattern),
      'asToken': _token(node.asToken),
      'type': _visit(node.type),
    });
  }

  @override
  Map<String, Object?> visitCatchClause(CatchClause node) {
    return _node('CatchClause', node, <String, Object?>{
      'onKeyword': _token(node.onKeyword),
      'exceptionType': _visit(node.exceptionType),
      'catchKeyword': _token(node.catchKeyword),
      'leftParenthesis': _token(node.leftParenthesis),
      'exceptionParameter': _visit(node.exceptionParameter),
      'comma': _token(node.comma),
      'stackTraceParameter': _visit(node.stackTraceParameter),
      'rightParenthesis': _token(node.rightParenthesis),
      'body': _visit(node.body),
    });
  }

  @override
  Map<String, Object?> visitCatchClauseParameter(CatchClauseParameter node) {
    return _node('CatchClauseParameter', node, <String, Object?>{
      'name': _token(node.name),
    });
  }

  @override
  Map<String, Object?> visitClassDeclaration(ClassDeclaration node) {
    return _annotated('ClassDeclaration', node, <String, Object?>{
      'augmentKeyword': _token(node.augmentKeyword),
      'abstractKeyword': _token(node.abstractKeyword),
      'sealedKeyword': _token(node.sealedKeyword),
      'baseKeyword': _token(node.baseKeyword),
      'interfaceKeyword': _token(node.interfaceKeyword),
      'finalKeyword': _token(node.finalKeyword),
      'mixinKeyword': _token(node.mixinKeyword),
      'classKeyword': _token(node.classKeyword),
      'namePart': _visit(node.namePart),
      'extendsClause': _visit(node.extendsClause),
      'withClause': _visit(node.withClause),
      'implementsClause': _visit(node.implementsClause),
      'nativeClause': _visit(node.nativeClause),
      'body': _visit(node.body),
    });
  }

  @override
  Map<String, Object?> visitClassTypeAlias(ClassTypeAlias node) {
    return _annotated('ClassTypeAlias', node, <String, Object?>{
      'augmentKeyword': _token(node.augmentKeyword),
      'abstractKeyword': _token(node.abstractKeyword),
      'sealedKeyword': _token(node.sealedKeyword),
      'baseKeyword': _token(node.baseKeyword),
      'interfaceKeyword': _token(node.interfaceKeyword),
      'finalKeyword': _token(node.finalKeyword),
      'mixinKeyword': _token(node.mixinKeyword),
      'typedefKeyword': _token(node.typedefKeyword),
      'name': _token(node.name),
      'typeParameters': _visit(node.typeParameters),
      'equals': _token(node.equals),
      'superclass': _visit(node.superclass),
      'withClause': _visit(node.withClause),
      'implementsClause': _visit(node.implementsClause),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitComment(Comment node) {
    return _node('Comment', node, <String, Object?>{
      'references': _visitList(node.references),
      'tokens': _tokenList(node.tokens),
    });
  }

  @override
  Map<String, Object?> visitCommentReference(CommentReference node) {
    return _node('CommentReference', node, <String, Object?>{
      'expression': _visit(node.expression),
    });
  }

  @override
  Map<String, Object?> visitCompilationUnit(CompilationUnit node) {
    return _node('CompilationUnit', node, <String, Object?>{
      'scriptTag': _visit(node.scriptTag),
      'directives': _visitList(node.directives),
      'declarations': _visitList(node.declarations),
    });
  }

  @override
  Map<String, Object?> visitConditionalExpression(ConditionalExpression node) {
    return _node('ConditionalExpression', node, <String, Object?>{
      'condition': _visit(node.condition),
      'question': _token(node.question),
      'thenExpression': _visit(node.thenExpression),
      'colon': _token(node.colon),
      'elseExpression': _visit(node.elseExpression),
    });
  }

  @override
  Map<String, Object?> visitConfiguration(Configuration node) {
    return _node('Configuration', node, <String, Object?>{
      'ifKeyword': _token(node.ifKeyword),
      'leftParenthesis': _token(node.leftParenthesis),
      'name': _visit(node.name),
      'equalToken': _token(node.equalToken),
      'value': _visit(node.value),
      'rightParenthesis': _token(node.rightParenthesis),
      'uri': _visit(node.uri),
    });
  }

  @override
  Map<String, Object?> visitConstantPattern(ConstantPattern node) {
    return _node('ConstantPattern', node, <String, Object?>{
      'constKeyword': _token(node.constKeyword),
      'expression': _visit(node.expression),
    });
  }

  @override
  Map<String, Object?> visitConstructorDeclaration(
    ConstructorDeclaration node,
  ) {
    return _annotated('ConstructorDeclaration', node, <String, Object?>{
      'augmentKeyword': _token(node.augmentKeyword),
      'externalKeyword': _token(node.externalKeyword),
      'constKeyword': _token(node.constKeyword),
      'factoryKeyword': _token(node.factoryKeyword),
      'newKeyword': _token(node.newKeyword),
      'typeName': _visit(node.typeName),
      'period': _token(node.period),
      'name': _token(node.name),
      'parameters': _visit(node.parameters),
      'separator': _token(node.separator),
      'initializers': _visitList(node.initializers),
      'redirectedConstructor': _visit(node.redirectedConstructor),
      'body': _visit(node.body),
    });
  }

  @override
  Map<String, Object?> visitConstructorFieldInitializer(
    ConstructorFieldInitializer node,
  ) {
    return _node('ConstructorFieldInitializer', node, <String, Object?>{
      'thisKeyword': _token(node.thisKeyword),
      'period': _token(node.period),
      'fieldName': _visit(node.fieldName),
      'equals': _token(node.equals),
      'expression': _visit(node.expression),
    });
  }

  @override
  Map<String, Object?> visitConstructorName(ConstructorName node) {
    return _node('ConstructorName', node, <String, Object?>{
      'type': _visit(node.type),
      'period': _token(node.period),
      'name': _visit(node.name),
    });
  }

  @override
  Map<String, Object?> visitConstructorReference(ConstructorReference node) {
    return _node('ConstructorReference', node, <String, Object?>{
      'constructorName': _visit(node.constructorName),
    });
  }

  @override
  Map<String, Object?> visitConstructorSelector(ConstructorSelector node) {
    return _node('ConstructorSelector', node, <String, Object?>{
      'period': _token(node.period),
      'name': _visit(node.name),
    });
  }

  @override
  Map<String, Object?> visitContinueStatement(ContinueStatement node) {
    return _node('ContinueStatement', node, <String, Object?>{
      'continueKeyword': _token(node.continueKeyword),
      'label': _visit(node.label),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitDeclaredIdentifier(DeclaredIdentifier node) {
    return _annotated('DeclaredIdentifier', node, <String, Object?>{
      'keyword': _token(node.keyword),
      'type': _visit(node.type),
      'name': _token(node.name),
    });
  }

  @override
  Map<String, Object?> visitDeclaredVariablePattern(
    DeclaredVariablePattern node,
  ) {
    return _node('DeclaredVariablePattern', node, <String, Object?>{
      'keyword': _token(node.keyword),
      'type': _visit(node.type),
      'name': _token(node.name),
    });
  }

  @override
  Map<String, Object?> visitDoStatement(DoStatement node) {
    return _node('DoStatement', node, <String, Object?>{
      'doKeyword': _token(node.doKeyword),
      'body': _visit(node.body),
      'whileKeyword': _token(node.whileKeyword),
      'leftParenthesis': _token(node.leftParenthesis),
      'condition': _visit(node.condition),
      'rightParenthesis': _token(node.rightParenthesis),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitDotShorthandConstructorInvocation(
    DotShorthandConstructorInvocation node,
  ) {
    return _node('DotShorthandConstructorInvocation', node, <String, Object?>{
      'constKeyword': _token(node.constKeyword),
      'period': _token(node.period),
      'constructorName': _visit(node.constructorName),
      'typeArguments': _visit(node.typeArguments),
      'argumentList': _visit(node.argumentList),
    });
  }

  @override
  Map<String, Object?> visitDotShorthandInvocation(
    DotShorthandInvocation node,
  ) {
    return _node('DotShorthandInvocation', node, <String, Object?>{
      'period': _token(node.period),
      'memberName': _visit(node.memberName),
      'typeArguments': _visit(node.typeArguments),
      'argumentList': _visit(node.argumentList),
    });
  }

  @override
  Map<String, Object?> visitDotShorthandPropertyAccess(
    DotShorthandPropertyAccess node,
  ) {
    return _node('DotShorthandPropertyAccess', node, <String, Object?>{
      'period': _token(node.period),
      'propertyName': _visit(node.propertyName),
    });
  }

  @override
  Map<String, Object?> visitDottedName(DottedName node) {
    return _node('DottedName', node, <String, Object?>{
      'tokens': _tokenList(node.tokens),
    });
  }

  @override
  Map<String, Object?> visitDoubleLiteral(DoubleLiteral node) {
    return _node('DoubleLiteral', node, <String, Object?>{
      'literal': _token(node.literal),
      'value': node.value,
    });
  }

  @override
  Map<String, Object?> visitEmptyClassBody(EmptyClassBody node) {
    return _node('EmptyClassBody', node, <String, Object?>{
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitEmptyEnumBody(EmptyEnumBody node) {
    return _node('EmptyEnumBody', node, <String, Object?>{
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitEmptyFunctionBody(EmptyFunctionBody node) {
    return _node('EmptyFunctionBody', node, <String, Object?>{
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitEmptyStatement(EmptyStatement node) {
    return _node('EmptyStatement', node, <String, Object?>{
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitEnumConstantArguments(EnumConstantArguments node) {
    return _node('EnumConstantArguments', node, <String, Object?>{
      'typeArguments': _visit(node.typeArguments),
      'constructorSelector': _visit(node.constructorSelector),
      'argumentList': _visit(node.argumentList),
    });
  }

  @override
  Map<String, Object?> visitEnumConstantDeclaration(
    EnumConstantDeclaration node,
  ) {
    return _annotated('EnumConstantDeclaration', node, <String, Object?>{
      'augmentKeyword': _token(node.augmentKeyword),
      'name': _token(node.name),
      'arguments': _visit(node.arguments),
    });
  }

  @override
  Map<String, Object?> visitEnumDeclaration(EnumDeclaration node) {
    return _annotated('EnumDeclaration', node, <String, Object?>{
      'augmentKeyword': _token(node.augmentKeyword),
      'enumKeyword': _token(node.enumKeyword),
      'namePart': _visit(node.namePart),
      'withClause': _visit(node.withClause),
      'implementsClause': _visit(node.implementsClause),
      'body': _visit(node.body),
    });
  }

  @override
  Map<String, Object?> visitExportDirective(ExportDirective node) {
    return _annotated('ExportDirective', node, <String, Object?>{
      'exportKeyword': _token(node.exportKeyword),
      'uri': _visit(node.uri),
      'configurations': _visitList(node.configurations),
      'combinators': _visitList(node.combinators),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitExpressionFunctionBody(
    ExpressionFunctionBody node,
  ) {
    return _node('ExpressionFunctionBody', node, <String, Object?>{
      'keyword': _token(node.keyword),
      'star': _token(node.star),
      'functionDefinition': _token(node.functionDefinition),
      'expression': _visit(node.expression),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitExpressionStatement(ExpressionStatement node) {
    return _node('ExpressionStatement', node, <String, Object?>{
      'expression': _visit(node.expression),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitExtendsClause(ExtendsClause node) {
    return _node('ExtendsClause', node, <String, Object?>{
      'extendsKeyword': _token(node.extendsKeyword),
      'superclass': _visit(node.superclass),
    });
  }

  @override
  Map<String, Object?> visitExtensionDeclaration(ExtensionDeclaration node) {
    return _annotated('ExtensionDeclaration', node, <String, Object?>{
      'augmentKeyword': _token(node.augmentKeyword),
      'extensionKeyword': _token(node.extensionKeyword),
      'typeKeyword': _token(node.typeKeyword),
      'name': _token(node.name),
      'typeParameters': _visit(node.typeParameters),
      'onClause': _visit(node.onClause),
      'body': _visit(node.body),
    });
  }

  @override
  Map<String, Object?> visitExtensionOnClause(ExtensionOnClause node) {
    return _node('ExtensionOnClause', node, <String, Object?>{
      'onKeyword': _token(node.onKeyword),
      'extendedType': _visit(node.extendedType),
    });
  }

  @override
  Map<String, Object?> visitExtensionOverride(ExtensionOverride node) {
    return _node('ExtensionOverride', node, <String, Object?>{
      'importPrefix': _visit(node.importPrefix),
      'name': _token(node.name),
      'typeArguments': _visit(node.typeArguments),
      'argumentList': _visit(node.argumentList),
    });
  }

  @override
  Map<String, Object?> visitExtensionTypeDeclaration(
    ExtensionTypeDeclaration node,
  ) {
    return _annotated('ExtensionTypeDeclaration', node, <String, Object?>{
      'augmentKeyword': _token(node.augmentKeyword),
      'extensionKeyword': _token(node.extensionKeyword),
      'typeKeyword': _token(node.typeKeyword),
      'namePart': _visit(node.namePart),
      'implementsClause': _visit(node.implementsClause),
      'body': _visit(node.body),
    });
  }

  @override
  Map<String, Object?> visitFieldDeclaration(FieldDeclaration node) {
    return _annotated('FieldDeclaration', node, <String, Object?>{
      'augmentKeyword': _token(node.augmentKeyword),
      'externalKeyword': _token(node.externalKeyword),
      'staticKeyword': _token(node.staticKeyword),
      'abstractKeyword': _token(node.abstractKeyword),
      'covariantKeyword': _token(node.covariantKeyword),
      'fields': _visit(node.fields),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitFieldFormalParameter(FieldFormalParameter node) {
    return _annotated('FieldFormalParameter', node, <String, Object?>{
      'requiredKeyword': _token(node.requiredKeyword),
      'covariantKeyword': _token(node.covariantKeyword),
      'constFinalOrVarKeyword': _token(node.constFinalOrVarKeyword),
      'type': _visit(node.type),
      'thisKeyword': _token(node.thisKeyword),
      'period': _token(node.period),
      'name': _token(node.name),
      'functionTypedSuffix': _visit(node.functionTypedSuffix),
      'defaultClause': _visit(node.defaultClause),
    });
  }

  @override
  Map<String, Object?> visitForEachPartsWithDeclaration(
    ForEachPartsWithDeclaration node,
  ) {
    return _node('ForEachPartsWithDeclaration', node, <String, Object?>{
      'loopVariable': _visit(node.loopVariable),
      'inKeyword': _token(node.inKeyword),
      'iterable': _visit(node.iterable),
    });
  }

  @override
  Map<String, Object?> visitForEachPartsWithIdentifier(
    ForEachPartsWithIdentifier node,
  ) {
    return _node('ForEachPartsWithIdentifier', node, <String, Object?>{
      'identifier': _visit(node.identifier),
      'inKeyword': _token(node.inKeyword),
      'iterable': _visit(node.iterable),
    });
  }

  @override
  Map<String, Object?> visitForEachPartsWithPattern(
    ForEachPartsWithPattern node,
  ) {
    return _node('ForEachPartsWithPattern', node, <String, Object?>{
      'metadata': _visitList(node.metadata),
      'keyword': _token(node.keyword),
      'pattern': _visit(node.pattern),
      'inKeyword': _token(node.inKeyword),
      'iterable': _visit(node.iterable),
    });
  }

  @override
  Map<String, Object?> visitForElement(ForElement node) {
    return _node('ForElement', node, <String, Object?>{
      'awaitKeyword': _token(node.awaitKeyword),
      'forKeyword': _token(node.forKeyword),
      'leftParenthesis': _token(node.leftParenthesis),
      'forLoopParts': _visit(node.forLoopParts),
      'rightParenthesis': _token(node.rightParenthesis),
      'body': _visit(node.body),
    });
  }

  @override
  Map<String, Object?> visitFormalParameterDefaultClause(
    FormalParameterDefaultClause node,
  ) {
    return _node('FormalParameterDefaultClause', node, <String, Object?>{
      'separator': _token(node.separator),
      'value': _visit(node.value),
    });
  }

  @override
  Map<String, Object?> visitFormalParameterList(FormalParameterList node) {
    return _node('FormalParameterList', node, <String, Object?>{
      'leftParenthesis': _token(node.leftParenthesis),
      'parameters': _visitList(node.parameters),
      'leftDelimiter': _token(node.leftDelimiter),
      'rightDelimiter': _token(node.rightDelimiter),
      'rightParenthesis': _token(node.rightParenthesis),
    });
  }

  @override
  Map<String, Object?> visitForPartsWithDeclarations(
    ForPartsWithDeclarations node,
  ) {
    return _node('ForPartsWithDeclarations', node, <String, Object?>{
      'variables': _visit(node.variables),
      'leftSeparator': _token(node.leftSeparator),
      'condition': _visit(node.condition),
      'rightSeparator': _token(node.rightSeparator),
      'updaters': _visitList(node.updaters),
    });
  }

  @override
  Map<String, Object?> visitForPartsWithExpression(
    ForPartsWithExpression node,
  ) {
    return _node('ForPartsWithExpression', node, <String, Object?>{
      'initialization': _visit(node.initialization),
      'leftSeparator': _token(node.leftSeparator),
      'condition': _visit(node.condition),
      'rightSeparator': _token(node.rightSeparator),
      'updaters': _visitList(node.updaters),
    });
  }

  @override
  Map<String, Object?> visitForPartsWithPattern(ForPartsWithPattern node) {
    return _node('ForPartsWithPattern', node, <String, Object?>{
      'variables': _visit(node.variables),
      'leftSeparator': _token(node.leftSeparator),
      'condition': _visit(node.condition),
      'rightSeparator': _token(node.rightSeparator),
      'updaters': _visitList(node.updaters),
    });
  }

  @override
  Map<String, Object?> visitForStatement(ForStatement node) {
    return _node('ForStatement', node, <String, Object?>{
      'awaitKeyword': _token(node.awaitKeyword),
      'forKeyword': _token(node.forKeyword),
      'leftParenthesis': _token(node.leftParenthesis),
      'forLoopParts': _visit(node.forLoopParts),
      'rightParenthesis': _token(node.rightParenthesis),
      'body': _visit(node.body),
    });
  }

  @override
  Map<String, Object?> visitFunctionDeclaration(FunctionDeclaration node) {
    return _annotated('FunctionDeclaration', node, <String, Object?>{
      'augmentKeyword': _token(node.augmentKeyword),
      'externalKeyword': _token(node.externalKeyword),
      'returnType': _visit(node.returnType),
      'propertyKeyword': _token(node.propertyKeyword),
      'name': _token(node.name),
      'functionExpression': _visit(node.functionExpression),
    });
  }

  @override
  Map<String, Object?> visitFunctionDeclarationStatement(
    FunctionDeclarationStatement node,
  ) {
    return _node('FunctionDeclarationStatement', node, <String, Object?>{
      'functionDeclaration': _visit(node.functionDeclaration),
    });
  }

  @override
  Map<String, Object?> visitFunctionExpression(FunctionExpression node) {
    return _node('FunctionExpression', node, <String, Object?>{
      'typeParameters': _visit(node.typeParameters),
      'parameters': _visit(node.parameters),
      'body': _visit(node.body),
    });
  }

  @override
  Map<String, Object?> visitFunctionExpressionInvocation(
    FunctionExpressionInvocation node,
  ) {
    return _node('FunctionExpressionInvocation', node, <String, Object?>{
      'function': _visit(node.function),
      'typeArguments': _visit(node.typeArguments),
      'argumentList': _visit(node.argumentList),
    });
  }

  @override
  Map<String, Object?> visitFunctionReference(FunctionReference node) {
    return _node('FunctionReference', node, <String, Object?>{
      'function': _visit(node.function),
      'typeArguments': _visit(node.typeArguments),
    });
  }

  @override
  Map<String, Object?> visitFunctionTypeAlias(FunctionTypeAlias node) {
    return _annotated('FunctionTypeAlias', node, <String, Object?>{
      'augmentKeyword': _token(node.augmentKeyword),
      'typedefKeyword': _token(node.typedefKeyword),
      'returnType': _visit(node.returnType),
      'name': _token(node.name),
      'typeParameters': _visit(node.typeParameters),
      'parameters': _visit(node.parameters),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitFunctionTypedFormalParameterSuffix(
    FunctionTypedFormalParameterSuffix node,
  ) {
    return _node('FunctionTypedFormalParameterSuffix', node, <String, Object?>{
      'typeParameters': _visit(node.typeParameters),
      'formalParameters': _visit(node.formalParameters),
      'question': _token(node.question),
    });
  }

  @override
  Map<String, Object?> visitGenericFunctionType(GenericFunctionType node) {
    return _node('GenericFunctionType', node, <String, Object?>{
      'returnType': _visit(node.returnType),
      'functionKeyword': _token(node.functionKeyword),
      'typeParameters': _visit(node.typeParameters),
      'parameters': _visit(node.parameters),
      'question': _token(node.question),
    });
  }

  @override
  Map<String, Object?> visitGenericTypeAlias(GenericTypeAlias node) {
    return _annotated('GenericTypeAlias', node, <String, Object?>{
      'augmentKeyword': _token(node.augmentKeyword),
      'typedefKeyword': _token(node.typedefKeyword),
      'name': _token(node.name),
      'typeParameters': _visit(node.typeParameters),
      'equals': _token(node.equals),
      'type': _visit(node.type),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitGuardedPattern(GuardedPattern node) {
    return _node('GuardedPattern', node, <String, Object?>{
      'pattern': _visit(node.pattern),
      'whenClause': _visit(node.whenClause),
    });
  }

  @override
  Map<String, Object?> visitHideCombinator(HideCombinator node) {
    return _node('HideCombinator', node, <String, Object?>{
      'keyword': _token(node.keyword),
      'hiddenNames': _visitList(node.hiddenNames),
    });
  }

  @override
  Map<String, Object?> visitIfElement(IfElement node) {
    return _node('IfElement', node, <String, Object?>{
      'ifKeyword': _token(node.ifKeyword),
      'leftParenthesis': _token(node.leftParenthesis),
      'expression': _visit(node.expression),
      'caseClause': _visit(node.caseClause),
      'rightParenthesis': _token(node.rightParenthesis),
      'thenElement': _visit(node.thenElement),
      'elseKeyword': _token(node.elseKeyword),
      'elseElement': _visit(node.elseElement),
    });
  }

  @override
  Map<String, Object?> visitIfStatement(IfStatement node) {
    return _node('IfStatement', node, <String, Object?>{
      'ifKeyword': _token(node.ifKeyword),
      'leftParenthesis': _token(node.leftParenthesis),
      'expression': _visit(node.expression),
      'caseClause': _visit(node.caseClause),
      'rightParenthesis': _token(node.rightParenthesis),
      'thenStatement': _visit(node.thenStatement),
      'elseKeyword': _token(node.elseKeyword),
      'elseStatement': _visit(node.elseStatement),
    });
  }

  @override
  Map<String, Object?> visitImplementsClause(ImplementsClause node) {
    return _node('ImplementsClause', node, <String, Object?>{
      'implementsKeyword': _token(node.implementsKeyword),
      'interfaces': _visitList(node.interfaces),
    });
  }

  @override
  Map<String, Object?> visitImplicitCallReference(ImplicitCallReference node) {
    return _node('ImplicitCallReference', node, <String, Object?>{
      'expression': _visit(node.expression),
      'typeArguments': _visit(node.typeArguments),
    });
  }

  @override
  Map<String, Object?> visitImportDirective(ImportDirective node) {
    return _annotated('ImportDirective', node, <String, Object?>{
      'importKeyword': _token(node.importKeyword),
      'uri': _visit(node.uri),
      'configurations': _visitList(node.configurations),
      'deferredKeyword': _token(node.deferredKeyword),
      'asKeyword': _token(node.asKeyword),
      'prefix': _visit(node.prefix),
      'combinators': _visitList(node.combinators),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitImportPrefixReference(ImportPrefixReference node) {
    return _node('ImportPrefixReference', node, <String, Object?>{
      'name': _token(node.name),
      'period': _token(node.period),
    });
  }

  @override
  Map<String, Object?> visitIndexExpression(IndexExpression node) {
    return _node('IndexExpression', node, <String, Object?>{
      'target': _visit(node.target),
      'period': _token(node.period),
      'question': _token(node.question),
      'leftBracket': _token(node.leftBracket),
      'index': _visit(node.index),
      'rightBracket': _token(node.rightBracket),
    });
  }

  @override
  Map<String, Object?> visitInstanceCreationExpression(
    InstanceCreationExpression node,
  ) {
    return _node('InstanceCreationExpression', node, <String, Object?>{
      'keyword': _token(node.keyword),
      'constructorName': _visit(node.constructorName),
      'argumentList': _visit(node.argumentList),
    });
  }

  @override
  Map<String, Object?> visitIntegerLiteral(IntegerLiteral node) {
    return _node('IntegerLiteral', node, <String, Object?>{
      'literal': _token(node.literal),
      'value': node.value,
    });
  }

  @override
  Map<String, Object?> visitInterpolationExpression(
    InterpolationExpression node,
  ) {
    return _node('InterpolationExpression', node, <String, Object?>{
      'leftBracket': _token(node.leftBracket),
      'expression': _visit(node.expression),
      'rightBracket': _token(node.rightBracket),
    });
  }

  @override
  Map<String, Object?> visitInterpolationString(InterpolationString node) {
    return _node('InterpolationString', node, <String, Object?>{
      'contents': _token(node.contents),
      'value': node.value,
    });
  }

  @override
  Map<String, Object?> visitIsExpression(IsExpression node) {
    return _node('IsExpression', node, <String, Object?>{
      'expression': _visit(node.expression),
      'isOperator': _token(node.isOperator),
      'notOperator': _token(node.notOperator),
      'type': _visit(node.type),
    });
  }

  @override
  Map<String, Object?> visitLabel(Label node) {
    return _node('Label', node, <String, Object?>{
      'name': _token(node.name),
      'colon': _token(node.colon),
    });
  }

  @override
  Map<String, Object?> visitLabeledStatement(LabeledStatement node) {
    return _node('LabeledStatement', node, <String, Object?>{
      'labels': _visitList(node.labels),
      'statement': _visit(node.statement),
    });
  }

  @override
  Map<String, Object?> visitLabelReference(LabelReference node) {
    return _node('LabelReference', node, <String, Object?>{
      'name': _token(node.name),
    });
  }

  @override
  Map<String, Object?> visitLibraryDirective(LibraryDirective node) {
    return _annotated('LibraryDirective', node, <String, Object?>{
      'libraryKeyword': _token(node.libraryKeyword),
      'name': _visit(node.name),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitListLiteral(ListLiteral node) {
    return _node('ListLiteral', node, <String, Object?>{
      'constKeyword': _token(node.constKeyword),
      'typeArguments': _visit(node.typeArguments),
      'leftBracket': _token(node.leftBracket),
      'elements': _visitList(node.elements),
      'rightBracket': _token(node.rightBracket),
    });
  }

  @override
  Map<String, Object?> visitListPattern(ListPattern node) {
    return _node('ListPattern', node, <String, Object?>{
      'typeArguments': _visit(node.typeArguments),
      'leftBracket': _token(node.leftBracket),
      'elements': _visitList(node.elements),
      'rightBracket': _token(node.rightBracket),
    });
  }

  @override
  Map<String, Object?> visitLogicalAndPattern(LogicalAndPattern node) {
    return _node('LogicalAndPattern', node, <String, Object?>{
      'leftOperand': _visit(node.leftOperand),
      'operator': _token(node.operator),
      'rightOperand': _visit(node.rightOperand),
    });
  }

  @override
  Map<String, Object?> visitLogicalOrPattern(LogicalOrPattern node) {
    return _node('LogicalOrPattern', node, <String, Object?>{
      'leftOperand': _visit(node.leftOperand),
      'operator': _token(node.operator),
      'rightOperand': _visit(node.rightOperand),
    });
  }

  @override
  Map<String, Object?> visitMapLiteralEntry(MapLiteralEntry node) {
    return _node('MapLiteralEntry', node, <String, Object?>{
      'keyQuestion': _token(node.keyQuestion),
      'key': _visit(node.key),
      'separator': _token(node.separator),
      'valueQuestion': _token(node.valueQuestion),
      'value': _visit(node.value),
    });
  }

  @override
  Map<String, Object?> visitMapPattern(MapPattern node) {
    return _node('MapPattern', node, <String, Object?>{
      'typeArguments': _visit(node.typeArguments),
      'leftBracket': _token(node.leftBracket),
      'elements': _visitList(node.elements),
      'rightBracket': _token(node.rightBracket),
    });
  }

  @override
  Map<String, Object?> visitMapPatternEntry(MapPatternEntry node) {
    return _node('MapPatternEntry', node, <String, Object?>{
      'key': _visit(node.key),
      'separator': _token(node.separator),
      'value': _visit(node.value),
    });
  }

  @override
  Map<String, Object?> visitMethodDeclaration(MethodDeclaration node) {
    return _annotated('MethodDeclaration', node, <String, Object?>{
      'augmentKeyword': _token(node.augmentKeyword),
      'externalKeyword': _token(node.externalKeyword),
      'modifierKeyword': _token(node.modifierKeyword),
      'returnType': _visit(node.returnType),
      'propertyKeyword': _token(node.propertyKeyword),
      'operatorKeyword': _token(node.operatorKeyword),
      'name': _token(node.name),
      'typeParameters': _visit(node.typeParameters),
      'parameters': _visit(node.parameters),
      'body': _visit(node.body),
    });
  }

  @override
  Map<String, Object?> visitMethodInvocation(MethodInvocation node) {
    return _node('MethodInvocation', node, <String, Object?>{
      'target': _visit(node.target),
      'operator': _token(node.operator),
      'methodName': _visit(node.methodName),
      'typeArguments': _visit(node.typeArguments),
      'argumentList': _visit(node.argumentList),
    });
  }

  @override
  Map<String, Object?> visitMixinDeclaration(MixinDeclaration node) {
    return _annotated('MixinDeclaration', node, <String, Object?>{
      'augmentKeyword': _token(node.augmentKeyword),
      'baseKeyword': _token(node.baseKeyword),
      'mixinKeyword': _token(node.mixinKeyword),
      'name': _token(node.name),
      'typeParameters': _visit(node.typeParameters),
      'onClause': _visit(node.onClause),
      'implementsClause': _visit(node.implementsClause),
      'body': _visit(node.body),
    });
  }

  @override
  Map<String, Object?> visitMixinOnClause(MixinOnClause node) {
    return _node('MixinOnClause', node, <String, Object?>{
      'onKeyword': _token(node.onKeyword),
      'superclassConstraints': _visitList(node.superclassConstraints),
    });
  }

  @override
  Map<String, Object?> visitNamedArgument(NamedArgument node) {
    return _node('NamedArgument', node, <String, Object?>{
      'name': _token(node.name),
      'colon': _token(node.colon),
      'argumentExpression': _visit(node.argumentExpression),
    });
  }

  @override
  Map<String, Object?> visitNamedType(NamedType node) {
    return _node('NamedType', node, <String, Object?>{
      'importPrefix': _visit(node.importPrefix),
      'name': _token(node.name),
      'typeArguments': _visit(node.typeArguments),
      'question': _token(node.question),
    });
  }

  @override
  Map<String, Object?> visitNameWithTypeParameters(
    NameWithTypeParameters node,
  ) {
    return _node('NameWithTypeParameters', node, <String, Object?>{
      'typeName': _token(node.typeName),
      'typeParameters': _visit(node.typeParameters),
    });
  }

  @override
  Map<String, Object?> visitNativeClause(NativeClause node) {
    return _node('NativeClause', node, <String, Object?>{
      'nativeKeyword': _token(node.nativeKeyword),
      'name': _visit(node.name),
    });
  }

  @override
  Map<String, Object?> visitNativeFunctionBody(NativeFunctionBody node) {
    return _node('NativeFunctionBody', node, <String, Object?>{
      'nativeKeyword': _token(node.nativeKeyword),
      'stringLiteral': _visit(node.stringLiteral),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitNullAssertPattern(NullAssertPattern node) {
    return _node('NullAssertPattern', node, <String, Object?>{
      'pattern': _visit(node.pattern),
      'operator': _token(node.operator),
    });
  }

  @override
  Map<String, Object?> visitNullAwareElement(NullAwareElement node) {
    return _node('NullAwareElement', node, <String, Object?>{
      'question': _token(node.question),
      'value': _visit(node.value),
    });
  }

  @override
  Map<String, Object?> visitNullCheckPattern(NullCheckPattern node) {
    return _node('NullCheckPattern', node, <String, Object?>{
      'pattern': _visit(node.pattern),
      'operator': _token(node.operator),
    });
  }

  @override
  Map<String, Object?> visitNullLiteral(NullLiteral node) {
    return _node('NullLiteral', node, <String, Object?>{
      'literal': _token(node.literal),
    });
  }

  @override
  Map<String, Object?> visitObjectPattern(ObjectPattern node) {
    return _node('ObjectPattern', node, <String, Object?>{
      'type': _visit(node.type),
      'leftParenthesis': _token(node.leftParenthesis),
      'fields': _visitList(node.fields),
      'rightParenthesis': _token(node.rightParenthesis),
    });
  }

  @override
  Map<String, Object?> visitParenthesizedExpression(
    ParenthesizedExpression node,
  ) {
    return _node('ParenthesizedExpression', node, <String, Object?>{
      'leftParenthesis': _token(node.leftParenthesis),
      'expression': _visit(node.expression),
      'rightParenthesis': _token(node.rightParenthesis),
    });
  }

  @override
  Map<String, Object?> visitParenthesizedPattern(ParenthesizedPattern node) {
    return _node('ParenthesizedPattern', node, <String, Object?>{
      'leftParenthesis': _token(node.leftParenthesis),
      'pattern': _visit(node.pattern),
      'rightParenthesis': _token(node.rightParenthesis),
    });
  }

  @override
  Map<String, Object?> visitPartDirective(PartDirective node) {
    return _annotated('PartDirective', node, <String, Object?>{
      'partKeyword': _token(node.partKeyword),
      'uri': _visit(node.uri),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitPartOfDirective(PartOfDirective node) {
    return _annotated('PartOfDirective', node, <String, Object?>{
      'partKeyword': _token(node.partKeyword),
      'ofKeyword': _token(node.ofKeyword),
      'uri': _visit(node.uri),
      'libraryName': _visit(node.libraryName),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitPatternAssignment(PatternAssignment node) {
    return _node('PatternAssignment', node, <String, Object?>{
      'pattern': _visit(node.pattern),
      'equals': _token(node.equals),
      'expression': _visit(node.expression),
    });
  }

  @override
  Map<String, Object?> visitPatternField(PatternField node) {
    return _node('PatternField', node, <String, Object?>{
      'name': _visit(node.name),
      'pattern': _visit(node.pattern),
    });
  }

  @override
  Map<String, Object?> visitPatternFieldName(PatternFieldName node) {
    return _node('PatternFieldName', node, <String, Object?>{
      'name': _token(node.name),
      'colon': _token(node.colon),
    });
  }

  @override
  Map<String, Object?> visitPatternVariableDeclaration(
    PatternVariableDeclaration node,
  ) {
    return _annotated('PatternVariableDeclaration', node, <String, Object?>{
      'keyword': _token(node.keyword),
      'pattern': _visit(node.pattern),
      'equals': _token(node.equals),
      'expression': _visit(node.expression),
    });
  }

  @override
  Map<String, Object?> visitPatternVariableDeclarationStatement(
    PatternVariableDeclarationStatement node,
  ) {
    return _node('PatternVariableDeclarationStatement', node, <String, Object?>{
      'declaration': _visit(node.declaration),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitPostfixExpression(PostfixExpression node) {
    return _node('PostfixExpression', node, <String, Object?>{
      'operand': _visit(node.operand),
      'operator': _token(node.operator),
    });
  }

  @override
  Map<String, Object?> visitPrefixedIdentifier(PrefixedIdentifier node) {
    return _node('PrefixedIdentifier', node, <String, Object?>{
      'prefix': _visit(node.prefix),
      'period': _token(node.period),
      'identifier': _visit(node.identifier),
    });
  }

  @override
  Map<String, Object?> visitPrefixExpression(PrefixExpression node) {
    return _node('PrefixExpression', node, <String, Object?>{
      'operator': _token(node.operator),
      'operand': _visit(node.operand),
    });
  }

  @override
  Map<String, Object?> visitPrimaryConstructorBody(
    PrimaryConstructorBody node,
  ) {
    return _annotated('PrimaryConstructorBody', node, <String, Object?>{
      'augmentKeyword': _token(node.augmentKeyword),
      'thisKeyword': _token(node.thisKeyword),
      'colon': _token(node.colon),
      'initializers': _visitList(node.initializers),
      'body': _visit(node.body),
    });
  }

  @override
  Map<String, Object?> visitPrimaryConstructorDeclaration(
    PrimaryConstructorDeclaration node,
  ) {
    return _node('PrimaryConstructorDeclaration', node, <String, Object?>{
      'constKeyword': _token(node.constKeyword),
      'typeName': _token(node.typeName),
      'typeParameters': _visit(node.typeParameters),
      'constructorName': _visit(node.constructorName),
      'formalParameters': _visit(node.formalParameters),
    });
  }

  @override
  Map<String, Object?> visitPrimaryConstructorName(
    PrimaryConstructorName node,
  ) {
    return _node('PrimaryConstructorName', node, <String, Object?>{
      'period': _token(node.period),
      'name': _token(node.name),
    });
  }

  @override
  Map<String, Object?> visitPropertyAccess(PropertyAccess node) {
    return _node('PropertyAccess', node, <String, Object?>{
      'target': _visit(node.target),
      'operator': _token(node.operator),
      'propertyName': _visit(node.propertyName),
    });
  }

  @override
  Map<String, Object?> visitRecordLiteral(RecordLiteral node) {
    return _node('RecordLiteral', node, <String, Object?>{
      'constKeyword': _token(node.constKeyword),
      'leftParenthesis': _token(node.leftParenthesis),
      'fields': _visitList(node.fields),
      'rightParenthesis': _token(node.rightParenthesis),
    });
  }

  @override
  Map<String, Object?> visitRecordLiteralNamedField(
    RecordLiteralNamedField node,
  ) {
    return _node('RecordLiteralNamedField', node, <String, Object?>{
      'name': _token(node.name),
      'colon': _token(node.colon),
      'fieldExpression': _visit(node.fieldExpression),
    });
  }

  @override
  Map<String, Object?> visitRecordPattern(RecordPattern node) {
    return _node('RecordPattern', node, <String, Object?>{
      'leftParenthesis': _token(node.leftParenthesis),
      'fields': _visitList(node.fields),
      'rightParenthesis': _token(node.rightParenthesis),
    });
  }

  @override
  Map<String, Object?> visitRecordTypeAnnotation(RecordTypeAnnotation node) {
    return _node('RecordTypeAnnotation', node, <String, Object?>{
      'leftParenthesis': _token(node.leftParenthesis),
      'positionalFields': _visitList(node.positionalFields),
      'namedFields': _visit(node.namedFields),
      'rightParenthesis': _token(node.rightParenthesis),
      'question': _token(node.question),
    });
  }

  @override
  Map<String, Object?> visitRecordTypeAnnotationNamedField(
    RecordTypeAnnotationNamedField node,
  ) {
    return _node('RecordTypeAnnotationNamedField', node, <String, Object?>{
      'metadata': _visitList(node.metadata),
      'type': _visit(node.type),
      'name': _token(node.name),
    });
  }

  @override
  Map<String, Object?> visitRecordTypeAnnotationNamedFields(
    RecordTypeAnnotationNamedFields node,
  ) {
    return _node('RecordTypeAnnotationNamedFields', node, <String, Object?>{
      'leftBracket': _token(node.leftBracket),
      'fields': _visitList(node.fields),
      'rightBracket': _token(node.rightBracket),
    });
  }

  @override
  Map<String, Object?> visitRecordTypeAnnotationPositionalField(
    RecordTypeAnnotationPositionalField node,
  ) {
    return _node('RecordTypeAnnotationPositionalField', node, <String, Object?>{
      'metadata': _visitList(node.metadata),
      'type': _visit(node.type),
      'name': _token(node.name),
    });
  }

  @override
  Map<String, Object?> visitRedirectingConstructorInvocation(
    RedirectingConstructorInvocation node,
  ) {
    return _node('RedirectingConstructorInvocation', node, <String, Object?>{
      'thisKeyword': _token(node.thisKeyword),
      'period': _token(node.period),
      'constructorName': _visit(node.constructorName),
      'argumentList': _visit(node.argumentList),
    });
  }

  @override
  Map<String, Object?> visitRegularFormalParameter(
    RegularFormalParameter node,
  ) {
    return _annotated('RegularFormalParameter', node, <String, Object?>{
      'requiredKeyword': _token(node.requiredKeyword),
      'covariantKeyword': _token(node.covariantKeyword),
      'constFinalOrVarKeyword': _token(node.constFinalOrVarKeyword),
      'type': _visit(node.type),
      'name': _token(node.name),
      'functionTypedSuffix': _visit(node.functionTypedSuffix),
      'defaultClause': _visit(node.defaultClause),
    });
  }

  @override
  Map<String, Object?> visitRelationalPattern(RelationalPattern node) {
    return _node('RelationalPattern', node, <String, Object?>{
      'operator': _token(node.operator),
      'operand': _visit(node.operand),
    });
  }

  @override
  Map<String, Object?> visitRestPatternElement(RestPatternElement node) {
    return _node('RestPatternElement', node, <String, Object?>{
      'operator': _token(node.operator),
      'pattern': _visit(node.pattern),
    });
  }

  @override
  Map<String, Object?> visitRethrowExpression(RethrowExpression node) {
    return _node('RethrowExpression', node, <String, Object?>{
      'rethrowKeyword': _token(node.rethrowKeyword),
    });
  }

  @override
  Map<String, Object?> visitReturnStatement(ReturnStatement node) {
    return _node('ReturnStatement', node, <String, Object?>{
      'returnKeyword': _token(node.returnKeyword),
      'expression': _visit(node.expression),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitScriptTag(ScriptTag node) {
    return _node('ScriptTag', node, <String, Object?>{
      'scriptTag': _token(node.scriptTag),
    });
  }

  @override
  Map<String, Object?> visitSetOrMapLiteral(SetOrMapLiteral node) {
    return _node('SetOrMapLiteral', node, <String, Object?>{
      'constKeyword': _token(node.constKeyword),
      'typeArguments': _visit(node.typeArguments),
      'leftBracket': _token(node.leftBracket),
      'elements': _visitList(node.elements),
      'rightBracket': _token(node.rightBracket),
    });
  }

  @override
  Map<String, Object?> visitShowCombinator(ShowCombinator node) {
    return _node('ShowCombinator', node, <String, Object?>{
      'keyword': _token(node.keyword),
      'shownNames': _visitList(node.shownNames),
    });
  }

  @override
  Map<String, Object?> visitSimpleIdentifier(SimpleIdentifier node) {
    return _node('SimpleIdentifier', node, <String, Object?>{
      'token': _token(node.token),
      'name': node.name,
    });
  }

  @override
  Map<String, Object?> visitSimpleStringLiteral(SimpleStringLiteral node) {
    return _node('SimpleStringLiteral', node, <String, Object?>{
      'literal': _token(node.literal),
      'value': node.value,
    });
  }

  @override
  Map<String, Object?> visitSpreadElement(SpreadElement node) {
    return _node('SpreadElement', node, <String, Object?>{
      'spreadOperator': _token(node.spreadOperator),
      'expression': _visit(node.expression),
    });
  }

  @override
  Map<String, Object?> visitStringInterpolation(StringInterpolation node) {
    return _node('StringInterpolation', node, <String, Object?>{
      'elements': _visitList(node.elements),
    });
  }

  @override
  Map<String, Object?> visitSuperConstructorInvocation(
    SuperConstructorInvocation node,
  ) {
    return _node('SuperConstructorInvocation', node, <String, Object?>{
      'superKeyword': _token(node.superKeyword),
      'period': _token(node.period),
      'constructorName': _visit(node.constructorName),
      'argumentList': _visit(node.argumentList),
    });
  }

  @override
  Map<String, Object?> visitSuperExpression(SuperExpression node) {
    return _node('SuperExpression', node, <String, Object?>{
      'superKeyword': _token(node.superKeyword),
    });
  }

  @override
  Map<String, Object?> visitSuperFormalParameter(SuperFormalParameter node) {
    return _annotated('SuperFormalParameter', node, <String, Object?>{
      'requiredKeyword': _token(node.requiredKeyword),
      'covariantKeyword': _token(node.covariantKeyword),
      'constFinalOrVarKeyword': _token(node.constFinalOrVarKeyword),
      'type': _visit(node.type),
      'superKeyword': _token(node.superKeyword),
      'period': _token(node.period),
      'name': _token(node.name),
      'functionTypedSuffix': _visit(node.functionTypedSuffix),
      'defaultClause': _visit(node.defaultClause),
    });
  }

  @override
  Map<String, Object?> visitSwitchCase(SwitchCase node) {
    return _node('SwitchCase', node, <String, Object?>{
      'labels': _visitList(node.labels),
      'keyword': _token(node.keyword),
      'expression': _visit(node.expression),
      'colon': _token(node.colon),
      'statements': _visitList(node.statements),
    });
  }

  @override
  Map<String, Object?> visitSwitchDefault(SwitchDefault node) {
    return _node('SwitchDefault', node, <String, Object?>{
      'labels': _visitList(node.labels),
      'keyword': _token(node.keyword),
      'colon': _token(node.colon),
      'statements': _visitList(node.statements),
    });
  }

  @override
  Map<String, Object?> visitSwitchExpression(SwitchExpression node) {
    return _node('SwitchExpression', node, <String, Object?>{
      'switchKeyword': _token(node.switchKeyword),
      'leftParenthesis': _token(node.leftParenthesis),
      'expression': _visit(node.expression),
      'rightParenthesis': _token(node.rightParenthesis),
      'leftBracket': _token(node.leftBracket),
      'cases': _visitList(node.cases),
      'rightBracket': _token(node.rightBracket),
    });
  }

  @override
  Map<String, Object?> visitSwitchExpressionCase(SwitchExpressionCase node) {
    return _node('SwitchExpressionCase', node, <String, Object?>{
      'guardedPattern': _visit(node.guardedPattern),
      'arrow': _token(node.arrow),
      'expression': _visit(node.expression),
    });
  }

  @override
  Map<String, Object?> visitSwitchPatternCase(SwitchPatternCase node) {
    return _node('SwitchPatternCase', node, <String, Object?>{
      'labels': _visitList(node.labels),
      'keyword': _token(node.keyword),
      'guardedPattern': _visit(node.guardedPattern),
      'colon': _token(node.colon),
      'statements': _visitList(node.statements),
    });
  }

  @override
  Map<String, Object?> visitSwitchStatement(SwitchStatement node) {
    return _node('SwitchStatement', node, <String, Object?>{
      'switchKeyword': _token(node.switchKeyword),
      'leftParenthesis': _token(node.leftParenthesis),
      'expression': _visit(node.expression),
      'rightParenthesis': _token(node.rightParenthesis),
      'leftBracket': _token(node.leftBracket),
      'members': _visitList(node.members),
      'rightBracket': _token(node.rightBracket),
    });
  }

  @override
  Map<String, Object?> visitSymbolLiteral(SymbolLiteral node) {
    return _node('SymbolLiteral', node, <String, Object?>{
      'poundSign': _token(node.poundSign),
      'components': _tokenList(node.components),
    });
  }

  @override
  Map<String, Object?> visitThisExpression(ThisExpression node) {
    return _node('ThisExpression', node, <String, Object?>{
      'thisKeyword': _token(node.thisKeyword),
    });
  }

  @override
  Map<String, Object?> visitThrowExpression(ThrowExpression node) {
    return _node('ThrowExpression', node, <String, Object?>{
      'throwKeyword': _token(node.throwKeyword),
      'expression': _visit(node.expression),
    });
  }

  @override
  Map<String, Object?> visitTopLevelVariableDeclaration(
    TopLevelVariableDeclaration node,
  ) {
    return _annotated('TopLevelVariableDeclaration', node, <String, Object?>{
      'augmentKeyword': _token(node.augmentKeyword),
      'externalKeyword': _token(node.externalKeyword),
      'abstractKeyword': _token(node.abstractKeyword),
      'variables': _visit(node.variables),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitTryStatement(TryStatement node) {
    return _node('TryStatement', node, <String, Object?>{
      'tryKeyword': _token(node.tryKeyword),
      'body': _visit(node.body),
      'catchClauses': _visitList(node.catchClauses),
      'finallyKeyword': _token(node.finallyKeyword),
      'finallyBlock': _visit(node.finallyBlock),
    });
  }

  @override
  Map<String, Object?> visitTypeArgumentList(TypeArgumentList node) {
    return _node('TypeArgumentList', node, <String, Object?>{
      'leftBracket': _token(node.leftBracket),
      'arguments': _visitList(node.arguments),
      'rightBracket': _token(node.rightBracket),
    });
  }

  @override
  Map<String, Object?> visitTypeLiteral(TypeLiteral node) {
    return _node('TypeLiteral', node, <String, Object?>{
      'type': _visit(node.type),
    });
  }

  @override
  Map<String, Object?> visitTypeParameter(TypeParameter node) {
    return _annotated('TypeParameter', node, <String, Object?>{
      'name': _token(node.name),
      'extendsKeyword': _token(node.extendsKeyword),
      'bound': _visit(node.bound),
    });
  }

  @override
  Map<String, Object?> visitTypeParameterList(TypeParameterList node) {
    return _node('TypeParameterList', node, <String, Object?>{
      'leftBracket': _token(node.leftBracket),
      'typeParameters': _visitList(node.typeParameters),
      'rightBracket': _token(node.rightBracket),
    });
  }

  @override
  Map<String, Object?> visitVariableDeclaration(VariableDeclaration node) {
    return _annotated('VariableDeclaration', node, <String, Object?>{
      'name': _token(node.name),
      'equals': _token(node.equals),
      'initializer': _visit(node.initializer),
    });
  }

  @override
  Map<String, Object?> visitVariableDeclarationList(
    VariableDeclarationList node,
  ) {
    return _annotated('VariableDeclarationList', node, <String, Object?>{
      'lateKeyword': _token(node.lateKeyword),
      'keyword': _token(node.keyword),
      'type': _visit(node.type),
      'variables': _visitList(node.variables),
    });
  }

  @override
  Map<String, Object?> visitVariableDeclarationStatement(
    VariableDeclarationStatement node,
  ) {
    return _node('VariableDeclarationStatement', node, <String, Object?>{
      'variables': _visit(node.variables),
      'semicolon': _token(node.semicolon),
    });
  }

  @override
  Map<String, Object?> visitWhenClause(WhenClause node) {
    return _node('WhenClause', node, <String, Object?>{
      'whenKeyword': _token(node.whenKeyword),
      'expression': _visit(node.expression),
    });
  }

  @override
  Map<String, Object?> visitWhileStatement(WhileStatement node) {
    return _node('WhileStatement', node, <String, Object?>{
      'whileKeyword': _token(node.whileKeyword),
      'leftParenthesis': _token(node.leftParenthesis),
      'condition': _visit(node.condition),
      'rightParenthesis': _token(node.rightParenthesis),
      'body': _visit(node.body),
    });
  }

  @override
  Map<String, Object?> visitWildcardPattern(WildcardPattern node) {
    return _node('WildcardPattern', node, <String, Object?>{
      'keyword': _token(node.keyword),
      'type': _visit(node.type),
      'name': _token(node.name),
    });
  }

  @override
  Map<String, Object?> visitWithClause(WithClause node) {
    return _node('WithClause', node, <String, Object?>{
      'withKeyword': _token(node.withKeyword),
      'mixinTypes': _visitList(node.mixinTypes),
    });
  }

  @override
  Map<String, Object?> visitYieldStatement(YieldStatement node) {
    return _node('YieldStatement', node, <String, Object?>{
      'yieldKeyword': _token(node.yieldKeyword),
      'star': _token(node.star),
      'expression': _visit(node.expression),
      'semicolon': _token(node.semicolon),
    });
  }
}
