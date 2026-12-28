import 'package:template_engine/template_engine.dart';

String dataTypeDocumentationRelativePath(
  String dataTypeDocumentationPath,
  String dataTypeName,
) {
  final markedName = RegExp(
    r'^<a\s+id="data-type"\s*>(.*?)</a>$',
    caseSensitive: false,
  ).firstMatch(dataTypeName);
  final plainDataTypeName = markedName?.group(1) ?? dataTypeName;
  final directory = dataTypeDocumentationPath
      .replaceAll('\\', '/')
      .replaceAll(RegExp(r'^/+|/+$'), '');
  final prefix = directory.isEmpty ? '' : '$directory/';
  return '$prefix${plainDataTypeName.toLowerCase()}.md';
}

String dataTypeDocumentationLinkPrefix(
  String outputPath,
  String documentationPath,
) {
  final outputDirectory = outputPath.replaceAll('\\', '/').split('/')
    ..removeLast();
  final documentationDirectory = documentationPath
      .replaceAll('\\', '/')
      .split('/')
      .where((segment) => segment.isNotEmpty)
      .toList();

  var commonSegments = 0;
  while (commonSegments < outputDirectory.length &&
      commonSegments < documentationDirectory.length &&
      outputDirectory[commonSegments] ==
          documentationDirectory[commonSegments]) {
    commonSegments++;
  }

  final relativeSegments = [
    for (var index = commonSegments; index < outputDirectory.length; index++)
      '..',
    ...documentationDirectory.skip(commonSegments),
  ];
  return relativeSegments.isEmpty ? '' : '${relativeSegments.join('/')}/';
}

/// Replaces marked datatype names with links to their documentation pages.
///
/// The marker content must be a datatype name in [grammar], matched
/// case-insensitively.
String linkDataTypeDocumentation(
  String markdown,
  Grammar grammar,
  String dataTypeDocumentationPath, {
  String linkPrefix = '',
}) {
  final documentationFiles = <String, String>{};
  for (final dataType in grammar.dataTypes) {
    final name = typeToString(dataType.datatypeType, includeGenerics: false);
    final path = dataTypeDocumentationRelativePath(
      dataTypeDocumentationPath,
      name,
    );
    final fileName = path.substring(path.lastIndexOf('/') + 1);
    final link = '$linkPrefix$fileName';
    documentationFiles[name.toLowerCase()] = link;
  }

  final names = documentationFiles.keys.toList()
    ..sort((left, right) => right.length.compareTo(left.length));
  if (names.isEmpty) return markdown;

  final dataTypeAnchorPattern = RegExp(
    r'<a\s+id="data-type"\s*>('
    '${names.map(RegExp.escape).join('|')})</a>',
    caseSensitive: false,
  );
  final anchorPatterns = {
    for (final entry in documentationFiles.entries)
      entry.key: (
        RegExp(
          r'\]\(#' + RegExp.escape(entry.key) + r'\)',
          caseSensitive: false,
        ),
        entry.value,
      ),
  };
  final lines = markdown.split('\n');
  var fenceLength = 0;
  for (var index = 0; index < lines.length; index++) {
    final line = lines[index];
    final fence = RegExp(r'^[ \t]{0,3}(`{3,})').firstMatch(line);
    if (fenceLength > 0) {
      if (fence != null &&
          fence[1]!.length >= fenceLength &&
          RegExp(r'^[ \t]{0,3}`{3,}[ \t]*\r?$').hasMatch(line)) {
        fenceLength = 0;
      }
      continue;
    }
    if (fence != null) {
      fenceLength = fence[1]!.length;
      continue;
    }

    var linkedLine = line;
    for (final pattern in anchorPatterns.values) {
      linkedLine = linkedLine.replaceAllMapped(
        pattern.$1,
        (_) => '](${pattern.$2})',
      );
    }
    lines[index] = linkedLine.replaceAllMapped(dataTypeAnchorPattern, (match) {
      final dataTypeName = match[1]!;
      final link = documentationFiles[dataTypeName.toLowerCase()]!;
      return '[$dataTypeName]($link)';
    });
  }
  return lines.join('\n');
}
