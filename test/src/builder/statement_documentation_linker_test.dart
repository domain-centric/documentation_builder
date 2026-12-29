import 'package:documentation_builder/src/builder/statement_documentation_linker.dart';
import 'package:shouldly/shouldly.dart';
import 'package:template_engine/template_engine.dart';
import 'package:test/test.dart';

void main() {
  test('links marked statement titles case-insensitively', () {
    final markdown = linkStatementDocumentation(
      '<a id="include-in-toc"><a id="statement">iF</a></a> '
          '<a id="statement">Variable assignment</a> '
          '<a id="statement">Unknown</a>',
      Grammar.standard(),
      r'doc\wiki\statements\',
      linkPrefix: 'statements/',
    );

    markdown.should.be(
      '<a id="include-in-toc">[iF](statements/if.md)</a> '
      '[Variable assignment](statements/variable_assignment.md) '
      '<a id="statement">Unknown</a>',
    );
  });

  test('does not link statement markers inside fenced code blocks', () {
    final markdown = linkStatementDocumentation(
      '<a id="statement">If</a>\n'
          '```html\n'
          '<a id="statement">Comment</a>\n'
          '```\n',
      Grammar.standard(),
      'statements',
    );

    markdown.should.be(
      '[If](if.md)\n'
      '```html\n'
      '<a id="statement">Comment</a>\n'
      '```\n',
    );
  });
}
