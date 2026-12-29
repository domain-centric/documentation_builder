import 'package:build/build.dart';
import 'package:documentation_builder/src/builder/documentation_builder.dart';
import 'package:documentation_builder/src/engine/template_engine.dart';
import 'package:template_engine/template_engine.dart';

/// Factory function that is referred to by the build.yaml file.
///
/// Alternatively you could create your custom factory function in case your
/// DocumentationBuilder needs to document a specific [Grammar], e.g.:
/// ```
/// Builder documentationBuilder(BuilderOptions options) =>
///     DocumentationBuilder.forSpecificGrammar(
///       options,
///       MyGrammar(),
///       'documentation/data_types/',
///     );
/// ```
///
/// The optional datatype and statement documentation paths are relative to the
/// package's `lib` directory. When set, one Markdown file is generated for
/// each datatype or statement, respectively.
Builder documentationBuilder(BuilderOptions builderOptions) =>
    DocumentationBuilder(builderOptions);

/// Factory for templates package-root documentation.
Builder documentationForTemplateEngine(BuilderOptions builderOptions) =>
    DocumentationBuilder.forTemplateEngine(
      builderOptions,
      grammarToDocument: documentationBuilderGrammar,
      statementDocumentationPath: 'doc/wiki/statements/',
      dataTypeDocumentationPath: 'doc/wiki/data_types/',
    );
