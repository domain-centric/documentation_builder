// ignore_for_file: deprecated_member_use

import 'dart:async';

import 'package:analyzer/dart/element/element.dart';
import 'package:build/build.dart';
import 'package:documentation_builder/src/builder/build_config.dart';
import 'package:documentation_builder/src/builder/data_type_documentation_linker.dart';
import 'package:documentation_builder/src/builder/new_line.dart';
import 'package:documentation_builder/src/builder/statement_documentation_linker.dart';
import 'package:documentation_builder/src/engine/function/project/pub_dev_project.dart';
import 'package:documentation_builder/src/engine/function/project/git_hub_project.dart';
import 'package:documentation_builder/src/engine/function/util/path_parsers.dart';
import 'package:documentation_builder/src/engine/template_engine.dart';
import 'package:template_engine/template_engine.dart';

/// Generates documentation files from template files.
/// This can be useful when you write documentation for a
/// [Dart](https://dart.dev/) or [Flutter](https://flutter.dev/) project
/// and want to reuse/import files or Dart documentation comments.
///
/// It can generate any type of text file e.g.:
/// * [README.md](https://github.com/domain-centric/documentation_builder/wiki/10-Examples#readmemd)
/// * [LICENSE](https://github.com/domain-centric/documentation_builder/wiki/10-Examples#license)
/// * [CHANGELOG.md](https://github.com/domain-centric/documentation_builder/wiki/10-Examples#changelogmd)
/// * [Example files](https://github.com/domain-centric/documentation_builder/wiki/10-Examples#examplemd)
/// * [GitHub wiki files](https://github.com/domain-centric/documentation_builder/wiki/10-Examples#pages)
/// * or any other text file
///
/// [documentation_builder] is not intended to generate API documentation.
/// Use [dartdoc](https://dart.dev/tools/dartdoc) instead.
///
/// # Features
/// [documentation_builder] uses the [template_engine] package with additional functions for documentation.
/// The most commonly used functions for documentation are:
/// * [Import Functions](https://github.com/domain-centric/documentation_builder/wiki/06-Functions#import-functions)
/// * [Generator Functions](https://github.com/domain-centric/documentation_builder/wiki/06-Functions#generator-functions)
/// * [Path Functions](https://github.com/domain-centric/documentation_builder/wiki/06-Functions#path-functions)
/// * [Link Functions](https://github.com/domain-centric/documentation_builder/wiki/06-Functions#link-functions)
/// * [Badge Functions](https://github.com/domain-centric/documentation_builder/wiki/06-Functions#badge-functions)
///

class DocumentationBuilder implements Builder {
  final BuilderOptions options;
  final engine = DocumentationTemplateEngine();
  final Grammar grammarToDocument;
  final bool buildTemplateFiles;
  final bool buildPackageRootDataTypeDocumentation;
  VariableMap? _cachedVariables;

  late String inputPath = InputPath().getValue(options);
  late String outputPath = OutputPath().getValue(options);

  /// Generates a *.md documentation file for each [DataTypeDefinition]
  /// at the given path relative to the builder's output root.
  /// No files will be generated when [dataTypeDocumentationPath] is null,
  /// which is the default unless the builders factory function is overridden
  /// (e.g. when a specific [Grammar] is being documented)
  late String? dataTypeDocumentationPath;

  /// Generates a Markdown file for each [StatementDefinition] at the given
  /// path relative to the builder's output root. Filenames are derived from
  /// the statement documentation titles.
  late String? statementDocumentationPath;

  late FileHeaderMap fileHeaders = FileHeaders().getValue(options);

  DocumentationBuilder(this.options)
    : grammarToDocument = documentationBuilderGrammar,
      dataTypeDocumentationPath = DataTypeDocumentationPath().getValue(options),
      statementDocumentationPath = StatementDocumentationPath().getValue(
        options,
      ),
      buildTemplateFiles = true,
      buildPackageRootDataTypeDocumentation = false;

  DocumentationBuilder.forSpecificGrammar(
    this.options,
    this.grammarToDocument, [
    String? dataTypeDocumentationPath,
    String? statementDocumentationPath,
  ]) : dataTypeDocumentationPath =
           dataTypeDocumentationPath ??
           DataTypeDocumentationPath().getValue(options),
       statementDocumentationPath =
           statementDocumentationPath ??
           StatementDocumentationPath().getValue(options),
       buildTemplateFiles = true,
       buildPackageRootDataTypeDocumentation = false;

  /// Builds templates and configured datatype or statement documentation at
  /// the package root.
  DocumentationBuilder.forTemplateEngine(
    this.options, {
    Grammar? grammarToDocument,
    String? dataTypeDocumentationPath,
    String? statementDocumentationPath,
  }) : grammarToDocument = grammarToDocument ?? documentationBuilderGrammar,
       dataTypeDocumentationPath =
           dataTypeDocumentationPath ??
           DataTypeDocumentationPath().getValue(options),
       statementDocumentationPath =
           statementDocumentationPath ??
           StatementDocumentationPath().getValue(options),
       buildTemplateFiles = true,
       buildPackageRootDataTypeDocumentation = true;

  /// Every template file that matches the [inputPath] expression
  /// will be read, parsed, rendered and the results will be
  /// stored according to the [outputPath] expression.
  @override
  Map<String, List<String>> get buildExtensions => {
    if (buildTemplateFiles) inputPath: [outputPath],
    if (dataTypeDocumentationPath != null || statementDocumentationPath != null)
      (buildPackageRootDataTypeDocumentation ? r'$package$' : r'$lib$'): [
        if (dataTypeDocumentationPath != null)
          for (final dataType in grammarToDocument.dataTypes)
            dataTypeDocumentationRelativePath(
              dataTypeDocumentationPath!,
              typeToString(dataType.datatypeType, includeGenerics: false),
            ),
        if (statementDocumentationPath != null)
          for (final statement in grammarToDocument.statements)
            statementDocumentationRelativePath(
              statementDocumentationPath!,
              statement.documentation.title,
            ),
      ],
  };

  @override
  Future<void> build(BuildStep buildStep) async {
    if (buildStep.inputId.path == r'lib/$lib$' ||
        buildStep.inputId.path == r'$package$') {
      if (dataTypeDocumentationPath != null) {
        await generateDataTypeDocumentation(buildStep);
      }
      if (statementDocumentationPath != null) {
        await generateStatementDocumentation(buildStep);
      }
      return;
    }

    var template = BuildStepFileTemplate(buildStep);
    if (await template.isTextFile) {
      await parseAndRenderTextTemplate(template, buildStep);
    } else {
      await copyFile(buildStep);
    }
  }

  Future<void> generateDataTypeDocumentation(BuildStep buildStep) async {
    final documentationMap = createDataTypeDocumentationMap(
      grammarToDocument,
      1,
      dataTypeDocumentationPath,
    );
    final outputIds = {
      for (final outputId in buildStep.allowedOutputs) outputId.path: outputId,
    };
    final variables = await createVariables(buildStep);
    final outputRoot = buildStep.inputId.path == r'$package$' ? '' : 'lib/';

    for (final entry in documentationMap.entries) {
      final outputPath =
          '$outputRoot${dataTypeDocumentationRelativePath(dataTypeDocumentationPath!, entry.key)}';
      final outputId = outputIds[outputPath];
      if (outputId == null) {
        throw StateError(
          'No build output was declared for datatype documentation: $outputPath',
        );
      }

      var linkedDocumentation = linkDataTypeDocumentation(
        entry.value,
        grammarToDocument,
        dataTypeDocumentationPath!,
      );
      if (statementDocumentationPath != null) {
        linkedDocumentation = linkStatementDocumentation(
          linkedDocumentation,
          grammarToDocument,
          statementDocumentationPath!,
          linkPrefix: dataTypeDocumentationLinkPrefix(
            outputId.path,
            '$outputRoot${statementDocumentationPath!}',
          ),
        );
      }
      final text = normalizeNewLines(
        await addOptionalHeader(
          buildStep,
          variables,
          outputId,
          linkedDocumentation,
        ),
      );
      await buildStep.writeAsString(outputId, text);
    }
  }

  Future<void> generateStatementDocumentation(BuildStep buildStep) async {
    final documentationPath = statementDocumentationPath!;
    final outputIds = {
      for (final outputId in buildStep.allowedOutputs) outputId.path: outputId,
    };
    final variables = await createVariables(buildStep);
    final outputRoot = buildStep.inputId.path == r'$package$' ? '' : 'lib/';

    for (final statement in grammarToDocument.statements) {
      final outputPath =
          '$outputRoot${statementDocumentationRelativePath(documentationPath, statement.documentation.title)}';
      final outputId = outputIds[outputPath];
      if (outputId == null) {
        throw StateError(
          'No build output was declared for statement documentation: $outputPath',
        );
      }

      var documentation = statement.documentation.createMarkdownDocumentation(
        grammarToDocument,
        1,
      );
      if (dataTypeDocumentationPath != null) {
        documentation = linkDataTypeDocumentation(
          documentation,
          grammarToDocument,
          dataTypeDocumentationPath!,
          linkPrefix: dataTypeDocumentationLinkPrefix(
            outputId.path,
            dataTypeDocumentationPath!,
          ),
        );
      }
      documentation = linkStatementDocumentation(
        documentation,
        grammarToDocument,
        documentationPath,
        linkPrefix: dataTypeDocumentationLinkPrefix(
          outputId.path,
          '$outputRoot$documentationPath',
        ),
      );
      final text = normalizeNewLines(
        await addOptionalHeader(buildStep, variables, outputId, documentation),
      );
      await buildStep.writeAsString(outputId, text);
    }
  }

  String _statementDocumentationLinkPrefix(
    String outputPath,
    String documentationPath,
  ) => dataTypeDocumentationLinkPrefix(
    outputPath,
    buildPackageRootDataTypeDocumentation
        ? documentationPath
        : 'lib/$documentationPath',
  );

  Future<void> parseAndRenderTextTemplate(
    BuildStepFileTemplate template,
    BuildStep buildStep,
  ) async {
    try {
      DocumentationTemplateEngine engine = DocumentationTemplateEngine();

      var parseResult = await engine.parseTemplate(template);
      if (parseResult.aggregatedErrorMessage.isNotEmpty) {
        log.warning(
          '${template.source}: ${parseResult.aggregatedErrorMessage}',
        );
      }
      var variables = await createVariables(buildStep);
      var renderResult = await engine.render(parseResult, variables: variables);
      if (renderResult.aggregatedErrorMessage.isNotEmpty) {
        log.warning(
          '${template.source}: ${renderResult.aggregatedErrorMessage}',
        );
      } else {
        /// Convention: each input will have 1 output
        var outputId = buildStep.allowedOutputs.first;
        var renderedText = renderResult.text;
        if (dataTypeDocumentationPath != null) {
          renderedText = linkDataTypeDocumentation(
            renderedText,
            grammarToDocument,
            dataTypeDocumentationPath!,
            linkPrefix: dataTypeDocumentationLinkPrefix(
              outputId.path,
              dataTypeDocumentationPath!,
            ),
          );
        }
        if (statementDocumentationPath != null) {
          renderedText = linkStatementDocumentation(
            renderedText,
            grammarToDocument,
            statementDocumentationPath!,
            linkPrefix: _statementDocumentationLinkPrefix(
              outputId.path,
              statementDocumentationPath!,
            ),
          );
        }
        var result = normalizeNewLines(
          await addOptionalHeader(buildStep, variables, outputId, renderedText),
        );
        buildStep.writeAsString(outputId, result);
      }
    } catch (e, stackTrace) {
      log.severe(e, stackTrace);
    }
  }

  Future<void> copyFile(BuildStep buildStep) async {
    // Read the binary content of the image
    final bytes = await buildStep.readAsBytes(buildStep.inputId);

    for (var outputId in buildStep.allowedOutputs) {
      // Write the binary content to the new location
      await buildStep.writeAsBytes(outputId, bytes);
    }
  }

  Future<Map<String, dynamic>> getVariables(BuildStep buildStep) async {
    if (_cachedVariables == null) {}
    return _cachedVariables!;
  }

  Future<String> addOptionalHeader(
    BuildStep buildStep,
    VariableMap variables,
    AssetId outputId,
    String text,
  ) async {
    var headerTemplate = fileHeaders.findFor(outputId);
    if (headerTemplate == null) {
      return text;
    }
    var parseResult = await engine.parseTemplate(headerTemplate);
    var renderResult = await engine.render(parseResult, variables: variables);
    if (renderResult.aggregatedErrorMessage.isNotEmpty) {
      log.warning(
        'Error while processing file header: ${renderResult.aggregatedErrorMessage}',
      );
      return text;
    }
    return '${renderResult.text}$newLine$text';
  }

  Future<VariableMap> createVariables(BuildStep buildStep) async => {
    BuilderVariable.id: this,
    BuildStepVariable.id: buildStep,
    GrammarToDocumentVariable.id: grammarToDocument,
    LibraryCacheVariable.id: await buildStep.fetchResource<LibraryCache>(
      libraryCacheResource,
    ),
    GitHubProject.id: await buildStep.fetchResource<GitHubProject>(
      gitHubProjectResource,
    ),
    PubDevProject.id: await buildStep.fetchResource<PubDevProject>(
      pubDevProjectResource,
    ),
  };
}

class BuildStepFileTemplate extends Template {
  final BuildStep buildStep;

  BuildStepFileTemplate(this.buildStep) {
    source = buildStep.inputId.path;
    sourceTitle = buildStep.inputId.path;
    text = buildStep.readAsString(buildStep.inputId);
  }

  Future<bool> get isTextFile async {
    try {
      await text;
      return true;
    } on FormatException {
      return false;
    }
  }
}

/// Helper class
class BuildStepVariable {
  static const String id = 'buildStep';

  /// gets the [BuildStep] from [RenderContext.variables] assuming it was put there first
  static BuildStep of(RenderContext context) => context.variables[id];
}

class BuilderVariable {
  static const String id = 'builder';

  /// gets the [Builder] from [RenderContext.variables] assuming it was put there first
  static Builder of(RenderContext context) => context.variables[id];
}

class GrammarToDocumentVariable {
  static const String id = 'grammarToDocument';

  /// gets the [Grammar] from [RenderContext.variables] assuming it was put there first
  static Grammar of(RenderContext context) => context.variables[id];
}

class LibraryCacheVariable {
  static const String id = 'libraryCache';

  /// gets a [Map] where key = [ProjectFilePath2]
  /// and value = a [LibraryElement] from the analyzer project.
  /// We cache these because creating them (parsing) takes time.
  static LibraryCache of(RenderContext context) => context.variables[id];
}

/// gets a [Map] where key = [ProjectFilePath2]
/// and value = a [LibraryElement] which is parser tree from the dart source code file.
/// We cache these because creating them (parsing) takes time.
typedef LibraryCache = Map<ProjectFilePath2, LibraryElement>;

final libraryCacheResource = Resource<LibraryCache>(() => {});
final gitHubProjectResource = Resource<GitHubProject>(
  () async => await GitHubProject.createForThisProject(),
);
final pubDevProjectResource = Resource<PubDevProject>(
  () async => await PubDevProject.createForThisProject(),
);
