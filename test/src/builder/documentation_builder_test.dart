import 'package:build/build.dart';
import 'package:documentation_builder/documentation_builder.dart';
import 'package:shouldly/shouldly.dart';
import 'package:template_engine/template_engine.dart';
import 'package:test/test.dart';

void main() {
  const options = BuilderOptions({
    'input_path': 'doc/template/{{filePath}}.template',
    'output_path': '{{filePath}}',
    'file_headers': {'.md': null},
  });

  test('uses documentationBuilderGrammar when no grammar is provided', () {
    final builder = DocumentationBuilder(options);
    identical(
      builder.grammarToDocument,
      documentationBuilderGrammar,
    ).should.beTrue();
  });

  test('factory accepts a package-specific grammar', () {
    final builder = myCustomDocumentationBuilder(options);

    builder.should.beOfType<DocumentationBuilder>();
    final documentationBuilder = builder as DocumentationBuilder;
    documentationBuilder.grammarToDocument.dataTypes
        .map((dataType) => dataType.datatypeType)
        .should
        .contain(Uri);
  });
}

Grammar _grammarWithUri() => Grammar.standard().withAdditionalDataTypes([
  DataTypeDefinition<Uri>(
    documentation: const DefinitionDocumentation(
      title: 'Uri',
      description: 'Represents a URI.',
    ),
    matches: (_) => false,
    parse: (_) =>
        throw UnsupportedError('URI parsing is not used in this test'),
  ),
]);

Builder myCustomDocumentationBuilder(BuilderOptions builderOptions) =>
    DocumentationBuilder.forSpecificGrammar(builderOptions, _grammarWithUri());
