import 'package:build/build.dart';
import 'package:documentation_builder/src/builder/documentation_builder.dart';
import 'package:template_engine/template_engine.dart';

/// Factory function that is referred to by the build.yaml file.
///
/// Alternatively you could create your custom factory function in case your 
/// DocumentationBuilder needs to document a specific [Grammar], e.g.:
/// Builder documentationBuilder(
///  BuilderOptions builderOptions) => DocumentationBuilder(
///    builderOptions, grammarToDocument: MyGrammar(),
///);
Builder documentationBuilder(
  BuilderOptions builderOptions) => DocumentationBuilder(
  builderOptions
);