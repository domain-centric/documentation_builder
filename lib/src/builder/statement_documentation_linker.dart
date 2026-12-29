import 'package:template_engine/template_engine.dart';

String statementDocumentationRelativePath(
  String statementDocumentationPath,
  String statementName,
) {
  final directory = statementDocumentationPath
      .replaceAll('\\', '/')
      .replaceAll(RegExp(r'^/+|/+$'), '');
  final prefix = directory.isEmpty ? '' : '$directory/';
  final fileName = statementName
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
      .replaceAll(RegExp(r'^_+|_+$'), '');
  return '$prefix$fileName.md';
}

/// Replaces marked statement names with links to their documentation pages.
///
/// The marker content must be a statement title in [grammar], matched
/// case-insensitively.
String linkStatementDocumentation(
  String markdown,
  Grammar grammar,
  String statementDocumentationPath, {
  String linkPrefix = '',
}) {
  final documentationFiles = <String, String>{};
  for (final statement in grammar.statements) {
    final name = statement.documentation.title;
    final path = statementDocumentationRelativePath(
      statementDocumentationPath,
      name,
    );
    final fileName = path.substring(path.lastIndexOf('/') + 1);
    documentationFiles[name.toLowerCase()] = '$linkPrefix$fileName';
  }

  final names = documentationFiles.keys.toList()
    ..sort((left, right) => right.length.compareTo(left.length));
  if (names.isEmpty) return markdown;

  final statementAnchorPattern = RegExp(
    r'<a\s+id="statement"\s*>('
    '${names.map(RegExp.escape).join('|')})</a>',
    caseSensitive: false,
  );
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

    lines[index] = line.replaceAllMapped(statementAnchorPattern, (match) {
      final statementName = match[1]!;
      final link = documentationFiles[statementName.toLowerCase()]!;
      return '[$statementName]($link)';
    });
  }
  return lines.join('\n');
}
