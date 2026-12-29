[//]: # (This file was generated from: doc/template/doc/wiki/04-Statements.md.template using the documentation_builder package)
# Statements
A [statement](https://en.wikipedia.org/wiki/Statement_(computer_science)) is a code block (or a combination of code blocks with text blocks between them) that performs an action. 
When a statement block or an expression block that calls a void-returning function or method is the only non-whitespace content on its line, its indentation and line ending are omitted from rendered output. Inline statement blocks and expression blocks preserve surrounding whitespace.

The following DataTypes are supported (click on the links below for more information):
* <a id="include-in-toc">[Comment](statements/comment.md)</a>
* <a id="include-in-toc">[Variable assignment](statements/variable_assignment.md)</a>
* <a id="include-in-toc">[If](statements/if.md)</a>
* <a id="include-in-toc">[For loop](statements/for_loop.md)</a>
* <a id="include-in-toc">[For each loop](statements/for_each_loop.md)</a>
* <a id="include-in-toc">[While loop](statements/while_loop.md)</a>
## Custom statements
The [template_engine](https://pub.dev/packages/template_engine) comes with its own statements, but you can also remove/change or add your own statement grammar. 

See <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/statement/custom_statement_test.dart">custom_statement_test.dart</a>
