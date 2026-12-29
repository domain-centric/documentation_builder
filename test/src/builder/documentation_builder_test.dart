import 'package:build/build.dart';
import 'package:documentation_builder/documentation_builder.dart';
import 'package:documentation_builder/src/builder/data_type_documentation_linker.dart';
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

  test('uses the datatype documentation path for links without outputs', () {
    final builder = DocumentationBuilder(
      const BuilderOptions({
        'input_path': 'doc/template/{{filePath}}.template',
        'output_path': '{{filePath}}',
        'file_headers': {'.md': null},
        'data_type_documentation_path': 'doc/wiki/data_types/',
      }),
    );

    builder.dataTypeDocumentationPath.should.be('doc/wiki/data_types/');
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

  test('combined builder accepts a custom grammar', () {
    final builder = DocumentationBuilder.forTemplateEngine(
      options,
      grammarToDocument: _grammarWithUri(),
    );

    builder.grammarToDocument.dataTypes
        .map((dataType) => dataType.datatypeType)
        .should
        .contain(Uri);
    builder.buildExtensions.containsKey(r'$package$').should.beFalse();
  });

  test(
    'template engine builder can generate statement docs at package root',
    () {
      final builder = DocumentationBuilder.forTemplateEngine(
        options,
        statementDocumentationPath: 'doc/wiki/statements',
      );

      builder.buildExtensions[r'$package$']!.should.contain(
        'doc/wiki/statements/if.md',
      );
      builder.buildExtensions.containsKey(r'$lib$').should.beFalse();
    },
  );

  test('declares one library output for each datatype when a path is set', () {
    final builder = DocumentationBuilder.forSpecificGrammar(
      options,
      _grammarWithUri(),
      'documentation/data_types/',
    );

    builder.buildExtensions[r'$lib$']!.should.contain(
      'documentation/data_types/uri.md',
    );
    expectedOutputs(builder, AssetId('test_package', r'lib/$lib$'))
        .map((output) => output.path)
        .should
        .contain('lib/documentation/data_types/uri.md');
  });

  test('declares a library output for each statement when a path is set', () {
    final builder = DocumentationBuilder(
      const BuilderOptions({
        'input_path': 'doc/template/{{filePath}}.template',
        'output_path': '{{filePath}}',
        'file_headers': {'.md': null},
        'statement_documentation_path': r'doc\wiki\statements\',
      }),
    );

    builder.statementDocumentationPath.should.be(r'doc\wiki\statements\');
    builder.buildExtensions[r'$lib$']!.should.contain(
      'doc/wiki/statements/if.md',
    );
    expectedOutputs(builder, AssetId('test_package', r'lib/$lib$'))
        .map((output) => output.path)
        .should
        .contain('lib/doc/wiki/statements/if.md');
  });

  test('links generated datatype references to sibling pages', () {
    final markdown = linkDataTypeDocumentation(
      '[String](#string) [List](#list) [Unknown](#unknown)',
      Grammar.standard(),
      r'doc\wiki\data_types\',
    );

    markdown.should.be(
      '[String](string.md) [List](list.md) [Unknown](#unknown)',
    );
  });

  test(
    'uses plain datatype names from documentation map keys for output paths',
    () {
      final documentationMap = createDataTypeDocumentationMap(
        Grammar.standard(),
        1,
        'doc/wiki/data_types',
      );
      final boolDataTypeName = documentationMap.keys.singleWhere(
        (name) => name.endsWith('bool</a>'),
      );

      dataTypeDocumentationRelativePath(
        'doc/wiki/data_types',
        boolDataTypeName,
      ).should.be('doc/wiki/data_types/bool.md');
    },
  );

  test('links marked datatype names case-insensitively', () {
    final markdown = linkDataTypeDocumentation(
      '<a id="data-type">sTrInG</a> '
          '<a id="data-type">uRI</a> '
          '<a id="data-type">Unknown</a> String',
      _grammarWithUri(),
      'data_types',
      linkPrefix: 'docs/',
    );

    markdown.should.be(
      '[sTrInG](docs/string.md) [uRI](docs/uri.md) '
      '<a id="data-type">Unknown</a> String',
    );
  });

  test('links datatype names to a documentation subdirectory', () {
    final markdown = linkDataTypeDocumentation(
      '* <a id="data-type">bool</a>\n'
          '* <a id="data-type">String</a>\n'
          '* <a id="data-type">Map</a>',
      Grammar.standard(),
      'doc/wiki/data_types',
      linkPrefix: 'data_types/',
    );

    markdown.should.be(
      '* [bool](data_types/bool.md)\n'
      '* [String](data_types/string.md)\n'
      '* [Map](data_types/map.md)',
    );
  });

  test('does not link datatype markers inside fenced code blocks', () {
    final markdown = linkDataTypeDocumentation(
      '<a id="data-type">String</a>\n'
          '```dart\n'
          '<a id="data-type">String</a> [String](#string)\n'
          '```\n'
          'String',
      Grammar.standard(),
      'data_types',
    );

    markdown.should.be(
      '[String](string.md)\n'
      '```dart\n'
      '<a id="data-type">String</a> [String](#string)\n'
      '```\n'
      'String',
    );
  });

  test('does not declare datatype outputs by default', () {
    final builder = DocumentationBuilder(options);

    builder.buildExtensions.containsKey(r'$lib$').should.beFalse();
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
