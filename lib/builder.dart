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
/// The optional datatype documentation path is relative to the package's
/// `lib` directory. When set, one markdown file is generated per datatype.
Builder documentationBuilder(BuilderOptions builderOptions) =>
    DocumentationBuilder(builderOptions);

/// Factory for templates and optional package-root datatype documentation.
///
/// The grammar defaults to [documentationBuilderGrammar]. The datatype
/// documentation path is read from the `data_type_documentation_path` build
/// option when present.
Builder documentationForTemplateEngine(BuilderOptions builderOptions) =>
    DocumentationBuilder.forTemplateEngine(
      builderOptions,
      grammarToDocument: documentationBuilderGrammar,
      dataTypeDocumentationPath: 'doc/wiki/data_types/',
    );
